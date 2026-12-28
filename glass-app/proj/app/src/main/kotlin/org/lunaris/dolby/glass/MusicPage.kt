package org.lunaris.dolby.glass

import android.os.SystemClock
import android.widget.Toast
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBars
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.produceState
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.core.graphics.drawable.toBitmap
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.repeatOnLifecycle
import com.kyant.capsule.ContinuousRoundedRectangle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.glass.GlassEmphasis
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedListPage
import io.github.neoruaa.glasmio.ui.GlasmioBottomSheet
import io.github.neoruaa.glasmio.ui.GlasmioButton
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioTextField
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R

private enum class MusicSection { Direct, Effect, About }
private enum class PickerFor { Player, Effect }

/** 开机后这段时间内连不上，当作模块还在启动 */
private const val STARTING_MILLIS = 150_000L

private val MusicTint = Color(0xFFFF375F)

/**
 * “ColorOS 音乐”页：并入模块的“ColorOS 音乐增强”的设置，内容和它原来的 KernelSU 网页一致，界面换成液态玻璃。
 * 上面一个分段切“直通 / 音效 / 关于”，和网页底部的三页对应。
 */
@Composable
fun MusicPage(listState: LazyListState = rememberLazyListState()) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    val haptic = rememberHaptics()
    val bottom = pageBottomPadding()

    var state by remember { mutableStateOf<MusicState?>(null) }
    // 连不上小程序：null 还没试过；刚开机时它要等系统起来，和真的没在跑分开说
    var offline by remember { mutableStateOf<Int?>(null) }
    // 没改成功时加一，让开关、分段、滑杆弹回实际的值
    var revert by remember { mutableIntStateOf(0) }
    val lifecycle = LocalLifecycleOwner.current.lifecycle
    val changes = remember { Mutex() }
    var section by rememberSaveable { mutableStateOf(MusicSection.Direct) }
    var picker by remember { mutableStateOf<PickerFor?>(null) }
    val unfolded = remember { mutableStateOf(setOf<String>()) }
    var pinned by remember { mutableStateOf<String?>(null) }

    fun toast(text: String) = Toast.makeText(context, text, Toast.LENGTH_SHORT).show()

    /** 读一遍设置和状态；连不上返回 false */
    suspend fun load(): Boolean {
        val r = withContext(Dispatchers.IO) { EnhanceClient.ask("state") }
        if (r == null) {
            offline = if (SystemClock.elapsedRealtime() < STARTING_MILLIS) R.string.music_starting else R.string.music_no_helper
            return false
        }
        offline = null
        val s = MusicState.parse(r.lines)
        state = s
        // 打开页面时正在放的那个播放器排第一、展开
        if (pinned == null) {
            pinned = s.playing.firstNotNullOfOrNull { p -> s.apps.firstOrNull { it.uid != null && it.uid % 100000 == p.uid } }?.name ?: ""
            pinned?.takeIf { it.isNotEmpty() }?.let { unfolded.value = unfolded.value + it }
        }
        return true
    }

    /** 改一项：成功就提示 [done]（null 不提示），失败说原因；之后重新读一遍 */
    fun change(vararg args: String, done: String? = null) {
        scope.launch {
            // 连着点几下时一项一项来，免得后读到的旧状态盖住新的
            changes.withLock {
                val r = withContext(Dispatchers.IO) { EnhanceClient.ask(*args) }
                when {
                    r == null -> toast(context.getString(R.string.music_no_helper))
                    !r.ok -> toast(r.message ?: context.getString(R.string.music_change_failed))
                    done != null -> toast(done)
                }
                load()
                if (r == null || !r.ok) revert++
            }
        }
    }

    // 只在页面看得见时查：进来（或从后台回来）读一遍，连不上就每 3 秒再试；
    // “直通”那一栏每 4 秒看一眼正在放什么。退到后台、熄屏就停。
    LaunchedEffect(lifecycle, section) {
        lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
            while (!changes.withLock { load() }) delay(3000)
            while (section == MusicSection.Direct) {
                delay(4000)
                val r = withContext(Dispatchers.IO) { EnhanceClient.ask("playing") } ?: continue
                state = state?.copy(playing = MusicState.parsePlaying(r.lines))
            }
        }
    }

    val restartText = stringResource(R.string.music_restart_saved)
    val routeSaved = stringResource(R.string.music_route_saved)

    val now = state?.let { nowPlaying(it) }

    GlasmioPinnedListPage(
        title = stringResource(R.string.music_tab_title),
        listState = listState,
        bottomPadding = bottom,
        backgroundColor = Color.Transparent,
    ) {
        val s = state
        if (s == null) {
            item {
                Text(
                    stringResource(offline ?: R.string.loading),
                    style = IosTypography.body,
                    color = GlasmioTheme.colors.secondaryContent,
                    modifier = Modifier.fillMaxWidth().padding(24.dp),
                    textAlign = TextAlign.Center,
                )
            }
            return@GlasmioPinnedListPage
        }

        // ---- 总开关和状态 ----
        item {
            GlassGroup {
                SwitchRow(
                    title = stringResource(R.string.music_master),
                    subtitle = when {
                        !s.master -> stringResource(R.string.music_master_off)
                        !s.running -> stringResource(R.string.music_solo_running)
                        !s.nomount -> stringResource(R.string.music_need_nomount)
                        else -> listOf(s.status, s.policyStatus).filter { it.isNotBlank() }.joinToString(" · ")
                            .ifBlank { stringResource(R.string.music_status_after_reboot) }
                    },
                    symbol = "music.note",
                    tint = MusicTint,
                    checked = s.master,
                    onCheckedChange = { on -> change("master", if (on) "1" else "0", done = restartText) },
                    first = true,
                    resetKey = revert,
                )
            }
        }
        if (s.restartNeeded) item(key = "restart") { RestartRow() }

        item {
            PickSegmented(
                items = listOf(
                    MusicSection.Direct to stringResource(R.string.music_section_direct),
                    MusicSection.Effect to stringResource(R.string.music_section_effect),
                    MusicSection.About to stringResource(R.string.music_section_about),
                ),
                value = section,
                onPick = { section = it },
                modifier = Modifier.fillMaxWidth().padding(horizontal = 4.dp, vertical = 4.dp),
            )
        }

        when (section) {
            MusicSection.Direct -> {
                now?.let { (name, p) -> item { NowPlayingCard(name, p) } }
                item { SectionHeader(stringResource(R.string.music_players)) }
                item { GlasmioGroupedTableFooter(stringResource(R.string.music_players_lead)) }
                val ordered = s.apps.sortedBy { if (it.name == pinned) 0 else 1 }
                if (ordered.isEmpty()) {
                    item {
                        GlassGroup {
                            GlasmioListRow(
                                title = stringResource(R.string.music_add_player),
                                subtitle = stringResource(R.string.music_no_players),
                                leading = { IconTile("plus", TileColors.accent) },
                                onClick = { picker = PickerFor.Player },
                                showTopSeparator = false,
                            )
                        }
                    }
                }
                for (app in ordered) {
                    item(key = "app:" + app.name) {
                        PlayerCard(
                            app = app,
                            lab = s.lab,
                            tidal = s.tidal,
                            open = app.name in unfolded.value,
                            revert = revert,
                            onToggle = {
                                unfolded.value = if (app.name in unfolded.value) unfolded.value - app.name else unfolded.value + app.name
                            },
                            onRoute = { route -> change("app", app.name, route, app.volume, done = routeSaved) },
                            onVolume = { v -> change("app", app.name, app.route, v) },
                            onTidal = { on ->
                                change("tidal", if (on) "on" else "off",
                                    done = context.getString(if (on) R.string.music_tidal_on else R.string.music_tidal_off))
                            },
                            onRemove = {
                                unfolded.value = unfolded.value - app.name
                                change("remove", app.name, done = context.getString(R.string.music_player_removed, appLabel(context, app.name)))
                            },
                        )
                    }
                }
                if (ordered.isNotEmpty()) {
                    item {
                        GlassGroup {
                            GlasmioListRow(
                                title = stringResource(R.string.music_add_player),
                                leading = { IconTile("plus", TileColors.accent) },
                                onClick = { picker = PickerFor.Player },
                                showTopSeparator = false,
                            )
                        }
                    }
                }

                item { SectionHeader(stringResource(R.string.music_common)) }
                item {
                    GlassGroup {
                        GlasmioListRow(
                            title = stringResource(R.string.music_direct_volume),
                            subtitle = stringResource(R.string.music_direct_volume_note),
                            leading = { IconTile("speaker.wave.2.fill", TileColors.treble) },
                            showTopSeparator = false,
                        )
                        VolumeControl(
                            modes = listOf("number" to stringResource(R.string.music_volume_auto), "off" to stringResource(R.string.music_volume_off)),
                            value = s.volume,
                            revert = revert,
                            onCommit = { change("volume", it) },
                        )
                        SwitchRow(
                            title = stringResource(R.string.music_direct_switch),
                            subtitle = stringResource(R.string.music_direct_switch_note),
                            symbol = "waveform.path",
                            tint = MusicTint,
                            checked = s.direct,
                            resetKey = revert,
                            onCheckedChange = { change("direct", if (it) "1" else "0", done = restartText) },
                        )
                        SwitchRow(
                            title = stringResource(R.string.music_resampler),
                            subtitle = stringResource(R.string.music_resampler_note),
                            symbol = "dial.medium.fill",
                            tint = TileColors.dialogue,
                            checked = s.resampler,
                            resetKey = revert,
                            onCheckedChange = { change("resampler", if (it) "1" else "0", done = context.getString(R.string.music_next_song)) },
                        )
                    }
                }
                item {
                    GlasmioGroupedTableFooter(stringResource(if (s.lab) R.string.music_scope_lab else R.string.music_scope))
                }
            }

            MusicSection.Effect -> {
                item { SectionHeader(stringResource(R.string.music_effect_apps)) }
                item { GlasmioGroupedTableFooter(stringResource(R.string.music_effect_lead)) }
                item {
                    GlassGroup {
                        s.policy.forEachIndexed { i, (name, stereo) ->
                            GlasmioListRow(
                                title = appLabel(context, name),
                                subtitle = name,
                                leading = { AppIcon(name) },
                                trailing = {
                                    // 只有垃圾桶能点，整行不能点，免得手滑删掉
                                    Box(
                                        Modifier.size(40.dp).clip(CapsuleShape).clickable {
                                            if (s.policy.size == 1) toast(context.getString(R.string.music_keep_one))
                                            else { haptic.tick(); change("policy", "remove", name, done = restartText) }
                                        },
                                        contentAlignment = Alignment.Center,
                                    ) {
                                        SfIcon("trash", stringResource(R.string.music_remove_app, appLabel(context, name)), tint = GlasmioTheme.colors.destructive, size = 18.dp)
                                    }
                                },
                                showTopSeparator = i > 0,
                            )
                            SwitchRow(
                                title = stringResource(R.string.music_stereo),
                                subtitle = when {
                                    s.stereoAll -> stringResource(R.string.music_stereo_all)
                                    s.own[name] == "spatial" -> stringResource(R.string.music_stereo_system)
                                    s.own[name] == "holo" -> stringResource(R.string.music_stereo_holo)
                                    else -> null
                                },
                                symbol = "dot.radiowaves.left.and.right",
                                tint = TileColors.surround,
                                checked = s.stereoAll || stereo == "1",
                                enabled = !s.stereoAll,
                                resetKey = revert,
                                onCheckedChange = { on ->
                                    change("stereo", name, if (on) "1" else "0",
                                        done = context.getString(if (on) R.string.music_stereo_on else R.string.music_stereo_off))
                                },
                            )
                        }
                        GlasmioListRow(
                            title = stringResource(R.string.music_add_app),
                            leading = { IconTile("plus", TileColors.accent) },
                            onClick = { picker = PickerFor.Effect },
                            showTopSeparator = s.policy.isNotEmpty(),
                        )
                    }
                }
                item { GlasmioGroupedTableFooter(stringResource(if (s.stereoAll) R.string.music_stereo_note_all else R.string.music_stereo_note)) }

                item { SectionHeader(stringResource(R.string.music_template)) }
                item { GlasmioGroupedTableFooter(stringResource(R.string.music_template_lead)) }
                item {
                    GlassGroup {
                        val models = listOf(
                            Triple("qqmusic", "com.tencent.qqmusic", R.string.music_template_qq to R.string.music_template_qq_note),
                            Triple("heytap", "com.heytap.music", R.string.music_template_heytap to R.string.music_template_heytap_note),
                            Triple("netease", "com.netease.cloudmusic", R.string.music_template_netease to R.string.music_template_netease_note),
                        )
                        models.forEachIndexed { i, (key, pkg, text) ->
                            GlasmioListRow(
                                title = stringResource(text.first),
                                subtitle = stringResource(text.second),
                                leading = { AppIcon(pkg) },
                                trailing = if (s.template == key) {
                                    { SfIcon("checkmark", null, tint = GlasmioTheme.colors.accent, size = 18.dp) }
                                } else null,
                                onClick = {
                                    if (s.template != key) {
                                        haptic.tick()
                                        change("template", key, done = restartText)
                                    }
                                },
                                showTopSeparator = i > 0,
                            )
                        }
                    }
                }
                if (s.policyStatus.isNotBlank()) item { GlasmioGroupedTableFooter(stringResource(R.string.music_policy_status, s.policyStatus)) }
            }

            MusicSection.About -> {
                item { SectionHeader(stringResource(R.string.music_lab)) }
                item {
                    GlassGroup {
                        SwitchRow(
                            title = stringResource(R.string.music_lab_all),
                            subtitle = stringResource(R.string.music_lab_all_note),
                            symbol = "flask.fill",
                            tint = TileColors.bass,
                            checked = s.lab,
                            resetKey = revert,
                            onCheckedChange = { on ->
                                change("lab", if (on) "1" else "0",
                                    done = context.getString(if (on) R.string.music_lab_on else R.string.music_next_song))
                            },
                            first = true,
                        )
                    }
                }
                item { GlasmioGroupedTableFooter(stringResource(R.string.music_lab_footer)) }
                item { SectionHeader(stringResource(R.string.music_info)) }
                item {
                    GlassGroup {
                        GlasmioListRow(title = stringResource(R.string.music_info_version), detail = s.version.ifBlank { "—" }, showTopSeparator = false)
                        GlasmioListRow(title = stringResource(R.string.music_info_supported), detail = stringResource(R.string.music_info_supported_value))
                        GlasmioListRow(title = stringResource(R.string.music_info_system), detail = s.system.replace('_', ' ').ifBlank { "—" })
                        GlasmioListRow(title = stringResource(R.string.music_info_author), detail = "Andrea-lyz · Apache-2.0")
                    }
                }
                item { GlasmioGroupedTableFooter(stringResource(R.string.music_info_footer)) }
            }
        }
    }

    // 选应用；音效名单标出系统本来就支持的
    val p = picker
    val stock by produceState<Map<String, String>>(emptyMap(), p) {
        if (p == PickerFor.Effect && value.isEmpty()) value = withContext(Dispatchers.IO) { MusicState.parseStock(EnhanceClient.ask("stock")?.lines.orEmpty()) }
    }
    val stockFull = stringResource(R.string.music_stock_full)
    val stockPart = stringResource(R.string.music_stock_part)
    val playerTag = stringResource(R.string.music_common_player)
    AppPickerSheet(
        visible = p != null,
        title = stringResource(if (p == PickerFor.Effect) R.string.music_add_app else R.string.music_add_player),
        has = { name -> if (p == PickerFor.Effect) state?.policy?.any { it.first == name } == true else state?.apps?.any { it.name == name } == true },
        onPick = { name ->
            picker = null
            if (p == PickerFor.Effect) change("policy", "add", name, done = restartText)
            else {
                unfolded.value = unfolded.value + name
                change("app", name, "direct", "global", done = context.getString(R.string.music_player_added, appLabel(context, name)))
            }
        },
        onDismiss = { picker = null },
        tag = { a ->
            when {
                p == PickerFor.Effect && stock[a.name] == "full" -> stockFull
                p == PickerFor.Effect && stock[a.name] == "part" -> stockPart
                a.player -> playerTag
                else -> null
            }
        },
    )
}

/** 正在放的、能叫出名字的那一个（系统自己的声音没有应用，不显示） */
@Composable
private fun nowPlaying(s: MusicState): Pair<String, MusicPlaying>? {
    val context = LocalContext.current
    for (p in s.playing) {
        val name = s.apps.firstOrNull { it.uid != null && it.uid % 100000 == p.uid }?.name ?: packageOfUid(context, p.uid) ?: continue
        return name to p
    }
    return null
}

@Composable
private fun NowPlayingCard(name: String, p: MusicPlaying) {
    val context = LocalContext.current
    val direct = p.output == "direct_pcm_out"
    val offload = p.output == "compress_offload_out"
    val bits = when (p.format) {
        "PCM_16_BIT" -> stringResource(R.string.music_bits_16)
        "PCM_24_BIT_PACKED", "PCM_8_24_BIT" -> stringResource(R.string.music_bits_24)
        "PCM_32_BIT" -> stringResource(R.string.music_bits_32)
        "PCM_FLOAT" -> stringResource(R.string.music_bits_float)
        else -> null
    }
    val db = p.db.toFloatOrNull()?.takeIf { direct }?.let { String.format(java.util.Locale.US, "%.1f dB", it).replace('-', '−') }
    val detail = listOfNotNull("${p.rate / 1000.0} kHz".replace(".0 kHz", " kHz"), bits, db).joinToString(" · ")
    val tag = stringResource(if (direct) R.string.music_tag_direct else if (offload) R.string.music_tag_offload else R.string.music_tag_mixer)
    GlassGroup {
        GlasmioListRow(
            title = appLabel(context, name),
            subtitle = detail,
            leading = { AppIcon(name) },
            trailing = {
                Text(
                    tag,
                    style = IosTypography.footnote,
                    color = if (direct) Color.White else GlasmioTheme.colors.secondaryContent,
                    modifier = Modifier
                        .clip(CapsuleShape)
                        .then(if (direct) Modifier.glassTint(MusicTint) else Modifier.glassTint(GlasmioTheme.colors.separator))
                        .padding(horizontal = 10.dp, vertical = 3.dp),
                )
            },
            showTopSeparator = false,
        )
    }
}

private fun Modifier.glassTint(color: Color): Modifier = this.then(Modifier.background(color))

@Composable
private fun PlayerCard(
    app: MusicApp,
    lab: Boolean,
    tidal: String,
    open: Boolean,
    revert: Int,
    onToggle: () -> Unit,
    onRoute: (String) -> Unit,
    onVolume: (String) -> Unit,
    onTidal: (Boolean) -> Unit,
    onRemove: () -> Unit,
) {
    val context = LocalContext.current
    val routeText = when {
        app.route == "default" -> stringResource(R.string.music_route_default)
        app.route == "all" && lab -> stringResource(R.string.music_route_all_short)
        else -> stringResource(R.string.music_route_direct)
    }
    val volumeText = when (app.volume) {
        "global" -> stringResource(R.string.music_volume_follow_short)
        "off" -> stringResource(R.string.music_volume_off_short)
        else -> stringResource(R.string.music_volume_value, decibel(app.volume.toIntOrNull() ?: 0))
    }
    val turn by animateFloatAsState(if (open) 90f else 0f, label = "fold")
    GlassGroup {
        GlasmioListRow(
            title = appLabel(context, app.name),
            subtitle = "$routeText · $volumeText",
            leading = { AppIcon(app.name) },
            trailing = { SfIcon("chevron.right", null, tint = GlasmioTheme.colors.secondaryContent, size = 16.dp, modifier = Modifier.rotate(turn)) },
            onClick = onToggle,
            showTopSeparator = false,
        )
        Reveal(open) {
            Field(stringResource(R.string.music_route)) {
                PickSegmented(
                    items = listOf("default" to stringResource(R.string.music_route_default), "direct" to stringResource(R.string.music_route_direct)),
                    value = if (app.route == "default") "default" else "direct",
                    resetKey = revert,
                    onPick = { onRoute(if (it == "direct" && app.route == "all") "all" else it) },
                    modifier = Modifier.fillMaxWidth(),
                )
                val note = when {
                    app.uid == null -> stringResource(R.string.music_not_installed)
                    app.route == "default" -> stringResource(R.string.music_route_default_note)
                    else -> null
                }
                if (note != null) FieldNote(note)
            }
            if (lab && app.route != "default") {
                Field(stringResource(R.string.music_rates)) {
                    PickSegmented(
                        items = listOf("direct" to stringResource(R.string.music_rates_88), "all" to stringResource(R.string.music_rates_all)),
                        value = app.route,
                        resetKey = revert,
                        onPick = onRoute,
                        modifier = Modifier.fillMaxWidth(),
                    )
                }
            }
            Field(stringResource(R.string.music_volume_comp)) {}
            VolumeControl(
                modes = listOf(
                    "global" to stringResource(R.string.music_volume_follow),
                    "number" to stringResource(R.string.music_volume_own),
                    "off" to stringResource(R.string.music_volume_off),
                ),
                value = app.volume,
                revert = revert,
                onCommit = onVolume,
            )
            if (app.name == TIDAL && tidal != "none") {
                SwitchRow(
                    title = stringResource(R.string.music_tidal_24),
                    subtitle = stringResource(if (tidal == "other") R.string.music_tidal_other else R.string.music_tidal_note),
                    symbol = "waveform",
                    tint = TileColors.device,
                    checked = tidal == "on",
                    resetKey = revert,
                    enabled = tidal != "other",
                    onCheckedChange = onTidal,
                )
            }
            GlasmioListRow(
                title = stringResource(R.string.music_remove_player),
                titleColor = GlasmioTheme.colors.destructive,
                leading = { SfIcon("trash", null, tint = GlasmioTheme.colors.destructive, size = 20.dp) },
                onClick = onRemove,
                showDisclosure = false,
            )
        }
    }
}

@Composable
private fun Field(label: String, content: @Composable () -> Unit) {
    Column(Modifier.fillMaxWidth().padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 4.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(label, style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent)
        content()
    }
}

@Composable
private fun FieldNote(text: String) {
    Text(text, style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent)
}

/**
 * 音量补偿：分段选模式；选“单独调 / 自动”这种带数字的才出现滑杆（−12～12 dB，松手才写）。
 * [modes] 里 key 为 "number" 的那一项代表数字。
 */
@Composable
private fun VolumeControl(modes: List<Pair<String, String>>, value: String, revert: Int, onCommit: (String) -> Unit) {
    val isNumber = value != "global" && value != "off"
    // 切到“不补偿”再切回来还记得原来的数字；没改成功时回到实际的值
    var number by remember(revert) { mutableStateOf(if (isNumber) value.removePrefix("+") else "0") }
    var mode by remember(value, revert) { mutableStateOf(if (isNumber) "number" else value) }
    PickSegmented(
        items = modes,
        value = mode,
        resetKey = revert,
        onPick = { m -> mode = m; onCommit(if (m == "number") number else m) },
        modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 6.dp),
    )
    if (mode == "number") {
        LevelSlider(
            label = stringResource(R.string.music_volume_slider),
            value = number.toIntOrNull() ?: 0,
            range = -12..12,
            resetKey = revert,
            onCommit = { v -> number = v.toString(); onCommit(number) },
            format = { decibel(it) },
        )
    }
}

/** 有改动要重启才生效：点两下才重启，免得手滑 */
@Composable
private fun RestartRow() {
    val scope = rememberCoroutineScope()
    var armed by remember { mutableStateOf(false) }
    LaunchedEffect(armed) { if (armed) { delay(3000); armed = false } }
    GlassGroup {
        GlasmioListRow(
            title = stringResource(R.string.music_restart_needed),
            leading = { IconTile("arrow.clockwise", TileColors.treble) },
            trailing = {
                GlasmioButton(
                    onClick = {
                        if (armed) scope.launch(Dispatchers.IO) { EnhanceClient.ask("reboot") } else armed = true
                    },
                    emphasis = GlassEmphasis.Prominent,
                ) {
                    Text(stringResource(if (armed) R.string.music_restart_again else R.string.music_restart))
                }
            },
            showTopSeparator = false,
        )
    }
}

/** 应用图标：后台读一次，之后从缓存拿 */
private val iconCache = HashMap<String, ImageBitmap?>()

@Composable
fun AppIcon(name: String, size: Int = 30) {
    val context = LocalContext.current
    val icon by produceState(synchronized(iconCache) { iconCache[name] }, name) {
        if (value == null && !synchronized(iconCache) { iconCache.containsKey(name) }) {
            val got = withContext(Dispatchers.IO) {
                try {
                    context.packageManager.getApplicationIcon(name).toBitmap(96, 96).asImageBitmap()
                } catch (_: Throwable) {
                    null
                }
            }
            synchronized(iconCache) { iconCache[name] = got }
            value = got
        }
    }
    val b = icon
    if (b != null) {
        Image(b, null, Modifier.size(size.dp).clip(ContinuousRoundedRectangle((size * 0.24f).dp)))
    } else {
        IconTile("app.fill", TileColors.leveler, size)
    }
}

@Composable
fun AppPickerSheet(
    visible: Boolean,
    title: String,
    has: (String) -> Boolean,
    onPick: (String) -> Unit,
    onDismiss: () -> Unit,
    /** 右边的小标签；返回 null 不显示 */
    tag: (InstalledApp) -> String?,
    /** 排在最前面的 */
    first: (InstalledApp) -> Boolean = { false },
) {
    val context = LocalContext.current
    var query by remember { mutableStateOf("") }
    val installed by produceState<List<InstalledApp>?>(null, visible) {
        if (visible && value == null) value = withContext(Dispatchers.IO) { installedApps(context) }
    }
    LaunchedEffect(visible) { if (visible) query = "" }
    val density = androidx.compose.ui.platform.LocalDensity.current
    val winH = with(density) { androidx.compose.ui.platform.LocalWindowInfo.current.containerSize.height.toDp() }
    val sysTop = WindowInsets.statusBars.asPaddingValues().calculateTopPadding()
    val sysBottom = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding()
    val listHeight = (winH - sysTop - sysBottom - 132.dp).coerceAtLeast(240.dp)

    GlasmioBottomSheet(onDismissRequest = onDismiss, visible = visible, title = title, skipPartiallyExpanded = true) {
        Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            GlasmioTextField(
                value = query,
                onValueChange = { query = it },
                placeholder = stringResource(R.string.music_search_hint),
                modifier = Modifier.fillMaxWidth(),
            )
            val list = installed
            val q = query.trim().lowercase()
            val found = list?.filter { !has(it.name) && (it.label.lowercase().contains(q) || it.name.lowercase().contains(q)) }?.sortedBy { !first(it) }
            Text(
                when {
                    list == null -> stringResource(R.string.music_reading_apps)
                    found.isNullOrEmpty() -> stringResource(R.string.music_none_found)
                    else -> stringResource(R.string.music_found, found.size)
                },
                style = IosTypography.footnote,
                color = GlasmioTheme.colors.secondaryContent,
                modifier = Modifier.fillMaxWidth().padding(horizontal = 4.dp),
            )
            LazyColumn(Modifier.fillMaxWidth().heightIn(max = listHeight)) {
                itemsIndexed(found.orEmpty(), key = { _, a -> a.name }) { i, a ->
                    GlasmioListRow(
                        title = a.label,
                        subtitle = a.name,
                        leading = { AppIcon(a.name) },
                        trailing = tag(a)?.let { text ->
                            { Text(text, style = IosTypography.caption1, color = GlasmioTheme.colors.secondaryContent) }
                        },
                        onClick = { onPick(a.name) },
                        showTopSeparator = i > 0,
                    )
                }
            }
        }
    }
}
