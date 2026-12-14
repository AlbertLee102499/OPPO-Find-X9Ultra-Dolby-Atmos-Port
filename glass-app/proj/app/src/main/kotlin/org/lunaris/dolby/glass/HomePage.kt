package org.lunaris.dolby.glass

import androidx.compose.foundation.lazy.rememberLazyListState

import androidx.compose.foundation.lazy.LazyListState

import androidx.compose.foundation.background
import android.content.Context
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.widget.Toast
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.currentComposer
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.kyant.capsule.ContinuousRoundedRectangle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.glass.GlassEmphasis
import io.github.neoruaa.glasmio.glass.GlassSurface
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedListPage
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioButton
import io.github.neoruaa.glasmio.ui.GlasmioGroupedList
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl
import io.github.neoruaa.glasmio.ui.GlasmioSlider
import io.github.neoruaa.glasmio.ui.GlasmioSwitch
import kotlin.math.roundToInt
import kotlinx.coroutines.flow.StateFlow
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.DolbyUiState
import org.lunaris.dolby.ui.OldUi
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel

internal data class Profile(val id: Int, val name: Int, val symbol: String)

/** 场景编号和原 App 一致（dolby_profile_values）。 */
internal val Profiles = listOf(
    Profile(0, R.string.dolby_profile_dynamic, "bolt.fill"),
    Profile(1, R.string.dolby_profile_video, "film"),
    Profile(2, R.string.dolby_profile_music, "music.note"),
    Profile(3, R.string.dolby_profile_game, "gamecontroller"),
    Profile(4, R.string.dolby_profile_work, "briefcase"),
    Profile(5, R.string.dolby_profile_casual, "cup.and.saucer"),
    Profile(6, R.string.dolby_profile_mood, "moon.stars"),
)

/** 智能均衡器的取值和原 App 一致（dolby_ieq_values）。 */
private val IeqOptions = listOf(
    0 to R.string.dolby_off,
    1 to R.string.dolby_detailed,
    2 to R.string.dolby_balanced,
    3 to R.string.dolby_warm,
)

/** “动态”场景下原 App 不显示调音项。 */
private const val DYNAMIC_PROFILE = 0

@Composable
fun HomePage(
    vm: DolbyViewModel,
    transparency: Int,
    onTransparencyChange: (Int) -> Unit,
    onTransparencyCommit: () -> Unit,
    onOpenAppProfiles: () -> Unit,
    onOpenAdvanced: () -> Unit,
    listState: LazyListState = rememberLazyListState(),
) {
    val state by vm.uiState.collectAsStateWithLifecycle()
    // 显示的场景以加载出的设置为准（settings.currentProfile：读之前已按保存的场景恢复杜比音效）。
    // 仓库里的实时值（currentProfile）在 App 刚启动时是 0，只在切场景时才更新，不能直接显示，
    // 否则后台划掉重开就显示成“动态”；这里只拿它的变化来触发重新加载。
    // 刚点的场景先显示（原 ViewModel 切场景后不会立刻刷新 uiState），设置重新加载后以加载结果为准。
    @Suppress("UNCHECKED_CAST")
    val liveProfile by (vm.currentProfile as StateFlow<Int>).collectAsStateWithLifecycle()
    val loadedProfile = (state as? DolbyUiState.Success)?.settings?.currentProfile
    var pickedProfile by remember(loadedProfile) { mutableStateOf<Int?>(null) }
    LaunchedEffect(liveProfile) {
        DbgLog.i("DolbyGlass", "home: liveProfile=$liveProfile, reload settings")
        vm.loadSettings()
    }
    LaunchedEffect((state as? DolbyUiState.Success)?.settings?.currentProfile) {
        DbgLog.i("DolbyGlass", "home: settings.currentProfile=" + (state as? DolbyUiState.Success)?.settings?.currentProfile)
    }
    val context = LocalContext.current
    val dark = GlasmioTheme.colors.isDark
    var confirmReset by remember { mutableStateOf(false) }
    val bottom = pageBottomPadding(WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding())
    val profileNames = Profiles.associate { it.id to stringResource(it.name) }
    val unknownName = stringResource(R.string.dolby_unknown)

    GlasmioPinnedListPage(
        title = stringResource(R.string.dolby_title),
        listState = listState,
        bottomPadding = bottom,
        backgroundColor = Color.Transparent,
    ) {
        val ui = state as? DolbyUiState.Success
        if (ui == null) {
            item {
                Text(
                    stringResource(R.string.loading),
                    style = IosTypography.body,
                    color = GlasmioTheme.colors.secondaryContent,
                    modifier = Modifier.fillMaxWidth().padding(24.dp),
                    textAlign = TextAlign.Center,
                )
            }
            return@GlasmioPinnedListPage
        }
        val settings = ui.settings
        val ps = ui.profileSettings
        val profile = pickedProfile ?: settings.currentProfile
        val profileName = profileNames[profile] ?: unknownName

        // 总开关 + 当前输出设备
        item {
            GlassGroup {
                GlasmioListRow(
                    title = stringResource(R.string.dolby_enable),
                    subtitle = if (settings.enabled) stringResource(R.string.dolby_on_with_profile, profileName)
                        else stringResource(R.string.dolby_off),
                    leading = { IconTile("waveform", if (settings.enabled) TileColors.accent else TileColors.leveler, 40) },
                    trailing = { val h = rememberHaptics(); GlasmioSwitch(checked = settings.enabled, onCheckedChange = { h.toggle(it); vm.setDolbyEnabled(it) }) },
                    showTopSeparator = false,
                )
                GlasmioListRow(
                    title = outputDeviceName(context, ui.isOnSpeaker),
                    leading = { IconTile(if (ui.isOnSpeaker) "speaker.wave.2.fill" else "headphones", TileColors.device) },
                )
                SpatialSwitchRow(onSpeaker = ui.isOnSpeaker)
            }
        }

        // 场景
        item { SectionHeader(stringResource(R.string.dolby_profile_title)) }
        item {
            val haptic = rememberHaptics()
            LazyRow(
                horizontalArrangement = Arrangement.spacedBy(10.dp),
                // 留够边距，按钮的柔光不被裁掉
                contentPadding = PaddingValues(horizontal = 6.dp + GlowBleed, vertical = 14.dp + GlowBleed),
                modifier = Modifier.glowBleed(),
            ) {
                items(Profiles, key = { it.id }) { p ->
                    val selected = p.id == profile
                    GlassSurface(
                        modifier = Modifier.size(width = 92.dp, height = 96.dp)
                            .glassGlow(ContinuousRoundedRectangle(24.dp), tint = if (selected) TileColors.accent else null, enabled = settings.enabled),
                        shape = ContinuousRoundedRectangle(24.dp),
                        emphasis = if (selected) GlassEmphasis.Prominent else GlassEmphasis.Regular,
                        enabled = settings.enabled,
                        onClick = {
                            DbgLog.i("DolbyGlass", "home: tap profile ${p.id} (shown=$profile live=$liveProfile)")
                            if (p.id != profile) {
                                haptic.tick()
                                pickedProfile = p.id
                                vm.setProfile(p.id)
                            }
                        },
                    ) {
                        val fg = if (selected) Color.White else GlasmioTheme.colors.content
                        Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                            SfIcon(p.symbol, null, tint = fg, size = 26.dp)
                            Spacer(Modifier.height(8.dp))
                            Text(stringResource(p.name), style = IosTypography.subheadline, color = fg, maxLines = 1)
                        }
                    }
                }
            }
        }

        // 调音（“动态”场景下原 App 不显示）
        item { SectionHeader(stringResource(R.string.dolby_category_settings)) }
        if (profile == DYNAMIC_PROFILE) {
            item { GlasmioGroupedTableFooter(stringResource(R.string.dolby_adv_settings_footer)) }
        } else {
            item {
                val on = settings.enabled
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_bass_enhancer), stringResource(R.string.dolby_bass_enhancer_summary),
                        "speaker.wave.3.fill", TileColors.bass, ps.bassLevel > 0, { vm.setBassLevel(if (it) 50 else 0) },
                        first = true, enabled = on,
                    )
                    Reveal(ps.bassLevel > 0) {
                        LevelSlider(stringResource(R.string.dolby_bass_level), ps.bassLevel, 0..100, { vm.setBassLevel(it) }, on)
                    }
                    SwitchRow(
                        stringResource(R.string.dolby_treble_enhancer), stringResource(R.string.dolby_treble_enhancer_summary),
                        "sparkles", TileColors.treble, ps.trebleLevel > 0, { vm.setTrebleLevel(if (it) 30 else 0) }, enabled = on,
                    )
                    Reveal(ps.trebleLevel > 0) {
                        LevelSlider(stringResource(R.string.dolby_treble_level), ps.trebleLevel, 0..100, { vm.setTrebleLevel(it) }, on)
                    }
                    SwitchRow(
                        stringResource(R.string.dolby_mid_enhancer), stringResource(R.string.dolby_mid_enhancer_summary),
                        "music.mic", TileColors.mid, ps.midLevel > 0, { vm.setMidLevel(if (it) 40 else 0) }, enabled = on,
                    )
                    Reveal(ps.midLevel > 0) {
                        LevelSlider(stringResource(R.string.dolby_mid_level), ps.midLevel, 0..100, { vm.setMidLevel(it) }, on)
                    }
                    SwitchRow(
                        stringResource(R.string.dolby_dialogue_enhancer), stringResource(R.string.dolby_dialogue_enhancer_summary),
                        "bubble.left.and.bubble.right.fill", TileColors.dialogue, ps.dialogueEnhancerEnabled,
                        { vm.setDialogueEnhancer(it) }, enabled = on,
                    )
                    Reveal(ps.dialogueEnhancerEnabled) {
                        LevelSlider(
                            stringResource(R.string.dolby_dialogue_enhancer_dolby_strength), ps.dialogueEnhancerAmount, 1..12,
                            { vm.setDialogueEnhancerAmount(it) }, on,
                        )
                    }
                    if (ui.isOnSpeaker) {
                        SwitchRow(
                            stringResource(R.string.dolby_spk_virtualizer), stringResource(R.string.dolby_spk_virtualizer_summary),
                            "hifispeaker.2.fill", TileColors.surround, ps.speakerVirtualizerEnabled,
                            { vm.setSpeakerVirtualizer(it) }, enabled = on,
                        )
                    } else {
                        SwitchRow(
                            stringResource(R.string.dolby_hp_virtualizer), stringResource(R.string.dolby_hp_virtualizer_summary),
                            "airpods.gen3", TileColors.surround, ps.headphoneVirtualizerEnabled,
                            { vm.setHeadphoneVirtualizer(it) }, enabled = on,
                        )
                        Reveal(ps.headphoneVirtualizerEnabled) {
                            LevelSlider(
                                stringResource(R.string.dolby_hp_virtualizer_dolby_strength), ps.stereoWideningAmount, 4..64,
                                { vm.setStereoWidening(it) }, on,
                            )
                        }
                    }
                    GlasmioListRow(
                        title = stringResource(R.string.more_tuning),
                        leading = { IconTile("slider.horizontal.3", TileColors.leveler) },
                        onClick = onOpenAdvanced,
                    )
                }
            }
        }

        // 智能均衡器
        item { SectionHeader(stringResource(R.string.dolby_ieq)) }
        item {
            PickSegmented(
                items = IeqOptions.map { (value, name) -> value to stringResource(name) },
                value = ps.ieqPreset,
                onPick = { vm.setIeqPreset(it) },
                enabled = settings.enabled,
                resetKey = profile,
                modifier = Modifier.fillMaxWidth(),
            )
        }

        // 按应用设置音效场景（玻璃分组列表重做，逻辑同原卡片）
        item { SectionHeader(stringResource(R.string.app_profiles_title)) }
        item {
            // 通知使用权提示：已授权时原组件自己不显示
            OldTheme(dark) { OldUi.notificationListenerCard(Modifier.fillMaxWidth(), currentComposer) }
        }
        item { AppProfileGlassCard(onManage = onOpenAppProfiles) }
        item { GlasmioGroupedTableFooter(stringResource(R.string.app_profiles_desc)) }

        // 界面：风格（液态玻璃 / 原版）和深浅色
        item { SectionHeader(stringResource(R.string.ui_section)) }
        item { GlassGroup { UiStyleGlassRows() } }
        item { GlasmioGroupedTableFooter(stringResource(R.string.ui_style_hint)) }

        // 外观：玻璃透明度
        item { SectionHeader(stringResource(R.string.glass_appearance)) }
        item {
            GlassGroup {
                Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
                    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                        Text(stringResource(R.string.glass_transparency), style = IosTypography.body,
                            color = GlasmioTheme.colors.content, modifier = Modifier.weight(1f))
                        Text("$transparency%", style = IosTypography.body, color = GlasmioTheme.colors.secondaryContent)
                    }
                    Spacer(Modifier.height(8.dp))
                    GlasmioSlider(
                        value = transparency.toFloat(),
                        onValueChange = { onTransparencyChange(it.roundToInt()) },
                        valueRange = 0f..100f,
                        onValueChangeFinished = onTransparencyCommit,
                        modifier = Modifier.fillMaxWidth(),
                    )
                    Spacer(Modifier.height(12.dp))
                    val presets = listOf(
                        GlassPreset.Frosted to stringResource(R.string.glass_frosted),
                        GlassPreset.Standard to stringResource(R.string.glass_standard),
                        GlassPreset.Clear to stringResource(R.string.glass_clear),
                    )
                    GlasmioSegmentedControl(
                        items = presets,
                        selected = GlassPreset.entries.firstOrNull { it.value == transparency },
                        onSelected = { onTransparencyChange(it.value); onTransparencyCommit() },
                        modifier = Modifier.fillMaxWidth().glassGlow(CapsuleShape),
                    )
                }
                // 柔光：所有按钮的液态玻璃柔光强度
                androidx.compose.foundation.layout.Box(
                    Modifier.fillMaxWidth().padding(start = 16.dp).height(0.5.dp)
                        .background(GlasmioTheme.colors.separator),
                )
                val glow = LocalGlow.current
                if (glow != null) Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
                    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                        Text(stringResource(R.string.glass_glow), style = IosTypography.body,
                            color = GlasmioTheme.colors.content, modifier = Modifier.weight(1f))
                        Text(if (glow.value == 0) stringResource(R.string.glass_glow_off) else "${glow.value}%",
                            style = IosTypography.body, color = GlasmioTheme.colors.secondaryContent)
                    }
                    Spacer(Modifier.height(8.dp))
                    GlasmioSlider(
                        value = glow.value.toFloat(),
                        onValueChange = { glow.value = it.roundToInt() },
                        valueRange = 0f..100f,
                        onValueChangeFinished = { glow.commit() },
                        modifier = Modifier.fillMaxWidth(),
                    )
                    Spacer(Modifier.height(12.dp))
                    val levels = listOf(
                        0 to stringResource(R.string.glass_glow_off),
                        25 to stringResource(R.string.glass_glow_soft),
                        GlowState.DEFAULT to stringResource(R.string.glass_standard),
                        75 to stringResource(R.string.glass_glow_bright),
                    )
                    GlasmioSegmentedControl(
                        items = levels,
                        selected = levels.firstOrNull { it.first == glow.value }?.first,
                        onSelected = { glow.value = it; glow.commit() },
                        modifier = Modifier.fillMaxWidth().glassGlow(CapsuleShape),
                    )
                }
            }
        }
        item { GlasmioGroupedTableFooter(stringResource(R.string.glass_transparency_hint) + "\n" + stringResource(R.string.glass_glow_hint)) }

        // 重置所有场景
        item {
            GlasmioButton(
                onClick = { confirmReset = true },
                destructive = true,
                modifier = Modifier.fillMaxWidth().padding(top = 8.dp).glassGlow(CapsuleShape, tint = Color(0xFFFF453A)),
            ) {
                Text(stringResource(R.string.dolby_reset_all))
            }
        }
    }

    GlasmioAlertDialog(
        visible = confirmReset,
        onDismissRequest = { confirmReset = false },
        title = stringResource(R.string.dolby_reset_all),
        message = stringResource(R.string.dolby_reset_all_message),
        buttons = listOf(
            GlasmioAlertButtonSpec(stringResource(R.string.cancel), { confirmReset = false }, role = GlasmioAlertButtonRole.Cancel),
            GlasmioAlertButtonSpec(stringResource(R.string.dolby_reset_all), {
                confirmReset = false
                vm.resetAllProfiles()
                Toast.makeText(context, R.string.dolby_reset_all_toast, Toast.LENGTH_SHORT).show()
            }, role = GlasmioAlertButtonRole.Destructive),
        ),
    )
}

enum class GlassPreset(val value: Int) { Frosted(15), Standard(50), Clear(85) }

/** 当前输出设备的名字：扬声器，或蓝牙/有线耳机的产品名。 */
private fun outputDeviceName(context: Context, onSpeaker: Boolean): String {
    if (onSpeaker) return context.getString(R.string.output_speaker)
    val am = context.getSystemService(AudioManager::class.java) ?: return context.getString(R.string.output_headphones)
    val preferred = listOf(
        AudioDeviceInfo.TYPE_BLE_HEADSET, AudioDeviceInfo.TYPE_BLUETOOTH_A2DP, AudioDeviceInfo.TYPE_BLE_SPEAKER,
        AudioDeviceInfo.TYPE_USB_HEADSET, AudioDeviceInfo.TYPE_WIRED_HEADPHONES, AudioDeviceInfo.TYPE_WIRED_HEADSET,
    )
    val devices = am.getDevices(AudioManager.GET_DEVICES_OUTPUTS)
    val device = preferred.firstNotNullOfOrNull { type -> devices.firstOrNull { it.type == type } }
    val name = device?.productName?.toString()?.trim().orEmpty()
    return name.ifEmpty { context.getString(R.string.output_headphones) }
}
