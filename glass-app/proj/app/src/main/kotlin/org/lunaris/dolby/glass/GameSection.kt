package org.lunaris.dolby.glass

import android.widget.Toast
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.size
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.repeatOnLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R

/** 模块 webui.sh 的 games state：每行一条，各栏用制表符隔开 */
data class GameState(
    /** 设置的档位、现在生效的档位（0 关 / 1 交给空间音频 / 2 只打开 / 3 杜比游戏音效） */
    val want: String = "",
    val now: String = "",
    val why: String = "",
    /** list：只对名单里的游戏放行；all：不分应用（元模块不支持，或档位不是 3） */
    val scope: String = "list",
    val check: String = "",
    /** 包名 → ok 已放行 / excluded 在 NoMount 里被排除 / missing 没安装 / closed 还没放行 */
    val games: List<Pair<String, String>> = emptyList(),
    /** 装着的、带杜比全景声插件的应用 */
    val dolby: Set<String> = emptySet(),
) {
    val listed get() = want == "3" && now == "3" && scope == "list"

    companion object {
        fun parse(lines: List<String>): GameState {
            var s = GameState()
            val games = ArrayList<Pair<String, String>>()
            val dolby = HashSet<String>()
            for (line in lines) {
                val f = line.split('\t')
                when (f[0]) {
                    "gamemode" -> s = s.copy(want = f.getOrElse(1) { "" }, now = f.getOrElse(2) { "" }, why = f.getOrElse(3) { "" }, scope = f.getOrElse(4) { "list" })
                    "check" -> s = s.copy(check = f.getOrElse(1) { "" })
                    "game" -> if (f.size >= 3) games += f[1] to f[2]
                    "dolby" -> if (f.size >= 2) dolby += f[1]
                }
            }
            return s.copy(games = games, dolby = dolby)
        }
    }
}

/**
 * “游戏全景声”：原模块 1.7.0 起只对名单里的游戏放行，原作者的界面是 KernelSU 里的网页，这里是同一份名单的玻璃版。
 * 和“音乐”页走同一条通道（enhance_ui.sh 的 games 子命令）。
 */
@Composable
fun GameSection() {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    val haptic = rememberHaptics()
    var state by remember { mutableStateOf<GameState?>(null) }
    var offline by remember { mutableStateOf(false) }
    var checking by remember { mutableStateOf(false) }
    var picking by remember { mutableStateOf(false) }
    val lock = remember { Mutex() }
    fun toast(text: String) = Toast.makeText(context, text, Toast.LENGTH_SHORT).show()

    suspend fun load(): Boolean {
        val r = withContext(Dispatchers.IO) { EnhanceClient.ask("games", "state") }
        offline = r == null || !r.ok
        if (r != null && r.ok) state = GameState.parse(r.lines)
        return !offline
    }

    fun change(vararg args: String, done: String?) {
        scope.launch {
            lock.withLock {
                val r = withContext(Dispatchers.IO) { EnhanceClient.ask("games", *args) }
                when {
                    r == null -> toast(context.getString(R.string.music_no_helper))
                    !r.ok -> toast(r.message ?: context.getString(R.string.music_change_failed))
                    done != null -> toast(done)
                }
                load()
            }
        }
    }

    val lifecycle = LocalLifecycleOwner.current.lifecycle
    LaunchedEffect(lifecycle) {
        lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
            while (!lock.withLock { load() }) delay(5000)
            // 游戏重装后 UID 会变，进来时补放行一次
            val s = state
            if (s != null && s.listed && s.games.any { it.second == "closed" }) change("sync", done = null)
        }
    }

    val s = state
    SectionHeader(stringResource(R.string.game_section))
    GlassGroup {
        GlasmioListRow(
            title = stringResource(R.string.game_title),
            subtitle = when {
                s == null -> stringResource(if (offline) R.string.hrir_no_helper else R.string.loading)
                s.want == "0" -> stringResource(R.string.game_off)
                s.want != s.now -> stringResource(R.string.game_not_active, s.why.replace(Regex("^ATMOS_GAME \\d fail "), "")).trim()
                s.listed -> stringResource(R.string.game_on)
                s.want == "3" -> stringResource(R.string.game_on_all)
                else -> stringResource(R.string.game_on_other)
            },
            leading = { IconTile("gamecontroller", TileColors.surround) },
            showTopSeparator = false,
        )
        if (s != null && s.want == "3") {
            for ((name, status) in s.games) {
                GlasmioListRow(
                    title = appLabel(context, name),
                    subtitle = stringResource(
                        when {
                            status == "missing" -> R.string.game_missing
                            status == "excluded" -> R.string.game_excluded
                            status == "ok" -> R.string.game_ok
                            s.listed -> R.string.game_closed
                            else -> R.string.game_saved
                        },
                    ),
                    leading = { AppIcon(name) },
                    trailing = {
                        Box(
                            Modifier.size(40.dp).clip(CapsuleShape).clickable {
                                haptic.tick()
                                change("remove", name, done = context.getString(R.string.game_removed, appLabel(context, name)))
                            },
                            contentAlignment = Alignment.Center,
                        ) {
                            SfIcon("trash", stringResource(R.string.music_remove_app, appLabel(context, name)), tint = GlasmioTheme.colors.destructive, size = 18.dp)
                        }
                    },
                )
            }
            GlasmioListRow(
                title = stringResource(R.string.game_add),
                leading = { IconTile("plus", TileColors.accent) },
                onClick = { picking = true },
            )
            GlasmioListRow(
                title = stringResource(R.string.game_check),
                subtitle = when {
                    checking -> stringResource(R.string.game_checking)
                    s.check.isBlank() -> stringResource(R.string.game_check_none)
                    else -> s.check
                },
                leading = { IconTile("waveform.path", TileColors.device) },
                onClick = {
                    if (!checking) {
                        checking = true
                        scope.launch {
                            lock.withLock {
                                withContext(Dispatchers.IO) { EnhanceClient.ask("games", "check") }
                                load()
                            }
                            checking = false
                        }
                    }
                },
                showDisclosure = false,
            )
        }
    }
    GlasmioGroupedTableFooter(stringResource(if (s == null || s.listed) R.string.game_footer else R.string.game_footer_all))

    val dolbyTag = stringResource(R.string.game_dolby_tag)
    AppPickerSheet(
        visible = picking,
        title = stringResource(R.string.game_add),
        has = { name -> state?.games?.any { it.first == name } == true },
        onPick = { name ->
            picking = false
            val label = appLabel(context, name)
            change("add", name, done = context.getString(if (state?.listed == true) R.string.game_added else R.string.game_added_later, label))
        },
        onDismiss = { picking = false },
        tag = { a -> if (state?.dolby?.contains(a.name) == true) dolbyTag else null },
        first = { a -> state?.dolby?.contains(a.name) == true },
    )
}
