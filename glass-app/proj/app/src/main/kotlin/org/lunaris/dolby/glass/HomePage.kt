package org.lunaris.dolby.glass

import androidx.compose.foundation.lazy.rememberLazyListState

import androidx.compose.foundation.lazy.LazyListState

import android.content.Context
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.widget.Toast
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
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
import androidx.compose.ui.res.stringArrayResource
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
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioSwitch
import kotlinx.coroutines.flow.StateFlow
import org.lunaris.dolby.R
import org.lunaris.dolby.fix.SoundField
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

/** 低音曲线：0 均衡 / 1 超低音增强 / 2 冲击力（dolby_bass_curve_values）。 */
private val BassCurves = listOf(0, 1, 2)

/** “动态”场景下原 App 不显示调音项。 */
private const val DYNAMIC_PROFILE = 0

@Composable
fun HomePage(
    vm: DolbyViewModel,
    onOpenAppearance: () -> Unit,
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
    val spatialRenders = rememberTakesStereo(headphones = (state as? DolbyUiState.Success)?.isOnSpeaker == false)
    val bottom = pageBottomPadding()
    val profileNames = Profiles.associate { it.id to stringResource(it.name) }
    val curveNames = stringArrayResource(R.array.dolby_bass_curve_entries)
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

        // 常用调音：低音、对白、虚拟环绕；高音、中音、响度平衡在“高级”页，两页不重复（“动态”场景下原 App 不显示）
        item { SectionHeader(stringResource(R.string.dolby_category_settings)) }
        if (profile == DYNAMIC_PROFILE) {
            item { GlasmioGroupedTableFooter(stringResource(R.string.dolby_adv_settings_footer)) }
        } else {
            item {
                val on = settings.enabled
                val field = rememberSoundField(vm, profile, ps)
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_bass_enhancer), stringResource(R.string.dolby_bass_enhancer_summary),
                        "speaker.wave.3.fill", TileColors.bass, ps.bassLevel > 0, { vm.setBassLevel(if (it) 50 else 0) },
                        first = true, enabled = on,
                    )
                    Reveal(ps.bassLevel > 0) {
                        LevelSlider(stringResource(R.string.dolby_bass_level), ps.bassLevel, 0..100, { vm.setBassLevel(it) }, on)
                        GlasmioListRow(
                            title = stringResource(R.string.dolby_bass_curve),
                            leading = { IconTile("waveform.path.ecg", TileColors.bass) },
                            enabled = on,
                        )
                        PickSegmented(
                            items = BassCurves.mapIndexed { i, v -> v to curveNames.getOrElse(i) { v.toString() } },
                            value = ps.bassCurve,
                            onPick = { vm.setBassCurve(it) },
                            enabled = on,
                            resetKey = profile,
                            modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp),
                        )
                    }
                    if (ui.isOnSpeaker) VirtualBassRows(field, on)
                    SwitchRow(
                        stringResource(R.string.dolby_dialogue_enhancer),
                        // 多声道里核心只处理中置；双声道歌曲进了空间音频，中置是空的
                        stringResource(if (!ui.isOnSpeaker && spatialRenders) R.string.dialogue_spatial_on else R.string.dolby_dialogue_enhancer_summary),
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
                            stringResource(R.string.dolby_spk_virtualizer), stringResource(R.string.field_speaker_hint),
                            "hifispeaker.2.fill", TileColors.surround, ps.speakerVirtualizerEnabled,
                            { vm.setSpeakerVirtualizer(it); if (it && field.crosstalk) field.set(SoundField.CROSSTALK, false) }, enabled = on,
                        )
                        SpeakerWidthRows(field, on) {
                            if (it && ps.speakerVirtualizerEnabled) vm.setSpeakerVirtualizer(false)   // 两个都是虚拟环绕，只留一个
                            field.set(SoundField.CROSSTALK, it)
                        }
                    } else {
                        SwitchRow(
                            stringResource(R.string.dolby_hp_virtualizer),
                            stringResource(if (spatialRenders) R.string.field_spatial_on else R.string.dolby_hp_virtualizer_summary),
                            "airpods.gen3", TileColors.surround, ps.headphoneVirtualizerEnabled,
                            { vm.setHeadphoneVirtualizer(it) }, enabled = on,
                        )
                        Reveal(ps.headphoneVirtualizerEnabled) { HeadphoneStyleRows(field, on, spatialRenders) }
                        // 原来的“强度”滑块去掉了：用这份调音文件时，核心里改它没有任何变化（见 patch/swdap_wide.S）
                        HeadphoneWidthRows(field, on, spatialRenders)
                    }
                    GlasmioListRow(
                        title = stringResource(R.string.more_tuning),
                        subtitle = stringResource(R.string.more_tuning_summary),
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

        // 外观单独一页：深浅色、风格、玻璃透明度、柔光、切到原版界面
        item {
            GlassGroup(Modifier.padding(top = 8.dp)) {
                GlasmioListRow(
                    title = stringResource(R.string.glass_appearance),
                    subtitle = stringResource(R.string.appearance_summary),
                    leading = { IconTile("paintpalette.fill", TileColors.surround) },
                    onClick = onOpenAppearance,
                    showTopSeparator = false,
                )
            }
        }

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
