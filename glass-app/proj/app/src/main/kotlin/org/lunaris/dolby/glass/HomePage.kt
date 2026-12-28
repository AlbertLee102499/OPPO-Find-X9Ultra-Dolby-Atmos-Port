package org.lunaris.dolby.glass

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
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.res.stringArrayResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.kyant.capsule.ContinuousRoundedRectangle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.glass.GlassEmphasis
import io.github.neoruaa.glasmio.glass.GlassSurface
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.flow.StateFlow
import org.lunaris.dolby.R
import org.lunaris.dolby.fix.SoundField
import org.lunaris.dolby.domain.models.DolbyUiState
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel

internal data class Profile(val id: Int, val name: Int, val symbol: String)

/** 场景编号和原 App 一致（dolby_profile_values）。 */
internal val Profiles = listOf(
    Profile(0, R.string.dolby_profile_dynamic, "bolt.fill"),
    Profile(1, R.string.dolby_profile_video, "film.fill"),
    Profile(2, R.string.dolby_profile_music, "music.note"),
    Profile(3, R.string.dolby_profile_game, "gamecontroller.fill"),
    Profile(4, R.string.dolby_profile_work, "briefcase.fill"),
    Profile(5, R.string.dolby_profile_casual, "cup.and.saucer.fill"),
    Profile(6, R.string.dolby_profile_mood, "moon.stars.fill"),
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

/** 响度平衡五档的档位号（dolby_volume_leveler_strength_values）；每档的实际参数在原 App 包里的 LevelerTuning。 */
private val LevelerAmounts = listOf(0, 1, 3, 6, 10)

/** “动态”场景由杜比按内容自己调，原 App 不显示调音项。 */
private const val DYNAMIC_PROFILE = 0

/**
 * 主页：最上面是声场图和总开关，下面选场景，再往下是这个场景的调音，按听感分成低音、声场、音色、响度四组。
 * 调音全在这一页，“高级”页只放手机和模块的功能。
 */
@Composable
fun HomePage(
    vm: DolbyViewModel,
    onOpenAppearance: () -> Unit,
    onOpenAppProfiles: () -> Unit,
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
    var confirmReset by remember { mutableStateOf(false) }
    val spatialRenders = rememberTakesStereo(headphones = (state as? DolbyUiState.Success)?.isOnSpeaker == false)
    val profileNames = Profiles.associate { it.id to stringResource(it.name) }
    val curveNames = stringArrayResource(R.array.dolby_bass_curve_entries)
    val levelerNames = stringArrayResource(R.array.dolby_volume_leveler_strength_entries)
    val levelerDescs = stringArrayResource(R.array.leveler_strength_desc)
    val unknownName = stringResource(R.string.dolby_unknown)

    DolbyPage(title = stringResource(R.string.dolby_title), listState = listState) {
        val ui = state as? DolbyUiState.Success
        if (ui == null) {
            item { LoadingText(stringResource(R.string.loading)) }
            return@DolbyPage
        }
        val settings = ui.settings
        val ps = ui.profileSettings
        val profile = pickedProfile ?: settings.currentProfile
        val dynamic = profile == DYNAMIC_PROFILE
        val on = settings.enabled
        val speaker = ui.isOnSpeaker

        // 总开关、声场图、空间音频
        item(key = "stage") {
            val field = rememberSoundField(vm, profile, ps)
            GlassGroup {
                GlasmioListRow(
                    title = stringResource(R.string.stage_title),
                    subtitle = stringResource(R.string.stage_subtitle, profileNames[profile] ?: unknownName, outputDeviceName(context, speaker)),
                    trailing = { RowSwitch(stringResource(R.string.stage_title), on, { vm.setDolbyEnabled(it) }) },
                    showTopSeparator = false,
                )
                StageView(
                    stage = stageOf(on, speaker, dynamic, spatialRenders, ps, field),
                    caption = stageCaption(on, speaker, dynamic, spatialRenders, ps, field),
                    color = sceneColor(profile, on).glow,
                )
                SpatialSwitchRow(onSpeaker = speaker)
            }
        }

        // 场景
        item { SectionHeader(stringResource(R.string.group_scene)) }
        item {
            SceneRow(profile, on) { id ->
                DbgLog.i("DolbyGlass", "home: tap profile $id (shown=$profile live=$liveProfile)")
                pickedProfile = id
                vm.setProfile(id)
            }
        }

        if (dynamic) {
            item { Footer(stringResource(R.string.dynamic_footer)) }
        } else {
            // 低音
            item { SectionHeader(stringResource(R.string.group_bass)) }
            item {
                val field = rememberSoundField(vm, profile, ps)
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_bass_enhancer), null,
                        "speaker.wave.3.fill", TileColors.bass, ps.bassLevel > 0, { vm.setBassLevel(if (it) 50 else 0) },
                        first = true, enabled = on,
                    )
                    Reveal(ps.bassLevel > 0) {
                        LevelSlider(stringResource(R.string.strength), ps.bassLevel, 0..100, { vm.setBassLevel(it) }, on, owner = stringResource(R.string.dolby_bass_enhancer))
                        PickSegmented(
                            items = BassCurves.mapIndexed { i, v -> v to curveNames.getOrElse(i) { v.toString() } },
                            value = ps.bassCurve,
                            onPick = { vm.setBassCurve(it) },
                            enabled = on,
                            resetKey = profile,
                            modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 14.dp),
                        )
                    }
                    if (speaker) VirtualBassRows(field, on)
                }
            }

            // 声场：空间音频在渲染时，这几项都不起作用，换成一句说明，不留一排没用的开关
            item { SectionHeader(stringResource(R.string.group_field)) }
            item {
                val field = rememberSoundField(vm, profile, ps)
                GlassGroup {
                    if (speaker) {
                        SwitchRow(
                            stringResource(R.string.virtual_surround), stringResource(R.string.virtual_speaker_hint),
                            "hifispeaker.2.fill", TileColors.surround, ps.speakerVirtualizerEnabled,
                            { vm.setSpeakerVirtualizer(it); if (it && field.crosstalk) field.set(SoundField.CROSSTALK, false) },
                            first = true, enabled = on,
                        )
                        SpeakerWidthRows(field, on) {
                            if (it && ps.speakerVirtualizerEnabled) vm.setSpeakerVirtualizer(false)   // 两个都是虚拟环绕，只留一个
                            field.set(SoundField.CROSSTALK, it)
                        }
                    } else if (spatialRenders) {
                        GlasmioListRow(
                            title = stringResource(R.string.field_by_spatial), subtitle = stringResource(R.string.field_by_spatial_hint),
                            leading = { IconTile("person.spatialaudio.fill", TileColors.surround) }, showTopSeparator = false,
                        )
                    } else {
                        SwitchRow(
                            stringResource(R.string.virtual_surround), stringResource(R.string.virtual_headphone_hint),
                            "airpods.gen3", TileColors.surround, ps.headphoneVirtualizerEnabled,
                            { vm.setHeadphoneVirtualizer(it) }, first = true, enabled = on,
                        )
                        Reveal(ps.headphoneVirtualizerEnabled) { HeadphoneStyleRows(field, on) }
                        // 原来的“强度”滑块去掉了：用这份调音文件时，核心里改它没有任何变化（见 patch/swdap_wide.S）
                        HeadphoneWidthRows(field, on)
                    }
                }
            }

            // 音色
            item { SectionHeader(stringResource(R.string.group_tone)) }
            item {
                GlassGroup {
                    GlasmioListRow(
                        title = stringResource(R.string.dolby_ieq), subtitle = stringResource(R.string.ieq_hint),
                        leading = { IconTile("sparkles", TileColors.accent) }, showTopSeparator = false, enabled = on,
                    )
                    PickSegmented(
                        items = IeqOptions.map { (value, name) -> value to stringResource(name) },
                        value = ps.ieqPreset,
                        onPick = { vm.setIeqPreset(it) },
                        enabled = on,
                        resetKey = profile,
                        modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 14.dp),
                    )
                    SwitchRow(
                        stringResource(R.string.dolby_treble_enhancer), null,
                        "music.quarternote.3", TileColors.treble, ps.trebleLevel > 0, { vm.setTrebleLevel(if (it) 30 else 0) }, enabled = on,
                    )
                    Reveal(ps.trebleLevel > 0) {
                        LevelSlider(stringResource(R.string.strength), ps.trebleLevel, 0..100, { vm.setTrebleLevel(it) }, on, owner = stringResource(R.string.dolby_treble_enhancer))
                    }
                    SwitchRow(
                        stringResource(R.string.dolby_mid_enhancer), null,
                        "music.mic", TileColors.mid, ps.midLevel > 0, { vm.setMidLevel(if (it) 40 else 0) }, enabled = on,
                    )
                    Reveal(ps.midLevel > 0) {
                        LevelSlider(stringResource(R.string.strength), ps.midLevel, 0..100, { vm.setMidLevel(it) }, on, owner = stringResource(R.string.dolby_mid_enhancer))
                    }
                    SwitchRow(
                        stringResource(R.string.dolby_dialogue_enhancer),
                        // 多声道里核心只处理中置；双声道歌曲进了空间音频，中置是空的
                        if (!speaker && spatialRenders) stringResource(R.string.dialogue_spatial_on) else null,
                        "bubble.left.and.bubble.right.fill", TileColors.dialogue, ps.dialogueEnhancerEnabled,
                        { vm.setDialogueEnhancer(it) }, enabled = on,
                    )
                    Reveal(ps.dialogueEnhancerEnabled) {
                        LevelSlider(stringResource(R.string.strength), ps.dialogueEnhancerAmount, 1..12, { vm.setDialogueEnhancerAmount(it) }, on, owner = stringResource(R.string.dolby_dialogue_enhancer))
                    }
                }
            }

            // 响度
            item { SectionHeader(stringResource(R.string.group_loudness)) }
            item {
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_volume_leveler), stringResource(R.string.leveler_hint),
                        "gauge.medium", TileColors.leveler, settings.volumeLevelerEnabled,
                        { vm.setVolumeLeveler(it) }, first = true, enabled = on,
                    )
                    Reveal(settings.volumeLevelerEnabled) {
                        PickSegmented(
                            items = LevelerAmounts.mapIndexed { i, v -> v to levelerNames.getOrElse(i) { v.toString() } },
                            value = settings.volumeLevelerAmount,
                            onPick = { vm.setVolumeLevelerAmount(it) },
                            enabled = on,
                            resetKey = profile,
                            modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp),
                        )
                        Text(
                            levelerDescs.getOrNull(LevelerAmounts.indexOf(settings.volumeLevelerAmount)).orEmpty(),
                            style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent,
                            modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, top = 8.dp, bottom = 14.dp),
                        )
                    }
                }
            }
        }

        // 按应用设置音效场景（玻璃分组列表重做，逻辑同原卡片）
        item { SectionHeader(stringResource(R.string.group_apps)) }
        item { NotificationAccessRow() }
        item { AppProfileGlassCard(onManage = onOpenAppProfiles) }

        // 外观单独一页：深浅色、风格、玻璃、底栏、切到原版界面
        item {
            GlassGroup(Modifier.padding(top = 14.dp)) {
                GlasmioListRow(
                    title = stringResource(R.string.glass_appearance),
                    leading = { IconTile("paintpalette.fill", TileColors.surround) },
                    onClick = onOpenAppearance,
                    showTopSeparator = false,
                )
            }
        }
        item { DestructiveRow(stringResource(R.string.dolby_reset_all)) { confirmReset = true } }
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

/** 横着滑的一排场景；打开页面时先滚到正在用的那个，它不会藏在屏幕外面 */
@Composable
private fun SceneRow(profile: Int, enabled: Boolean, onPick: (Int) -> Unit) {
    val haptic = rememberHaptics()
    val list = rememberLazyListState(initialFirstVisibleItemIndex = (Profiles.indexOfFirst { it.id == profile } - 1).coerceAtLeast(0))
    // 系统字号调大时整块跟着变大，名字不会被截断
    val scale = LocalDensity.current.fontScale.coerceIn(1f, 1.6f)
    LazyRow(
        state = list,
        horizontalArrangement = Arrangement.spacedBy(10.dp),
        // 留够边距，按钮的柔光不被裁掉
        contentPadding = PaddingValues(horizontal = GlowBleed, vertical = 4.dp + GlowBleed),
        modifier = Modifier.glowBleed(),
    ) {
        items(Profiles, key = { it.id }) { p ->
            val selected = p.id == profile
            val color = sceneColor(p.id, enabled)
            // 选中的块用场景自己的颜色，和环境光、声场图一致
            CompositionLocalProvider(LocalGlassColors provides GlasmioTheme.colors.copy(prominentContainer = color.tile)) {
                GlassSurface(
                    modifier = Modifier.size(width = 92.dp * scale, height = 92.dp * scale)
                        .glassGlow(SceneShape, tint = if (selected) color.glow else null, enabled = enabled)
                        .semantics { this.selected = selected; role = Role.RadioButton },
                    shape = SceneShape,
                    emphasis = if (selected) GlassEmphasis.Prominent else GlassEmphasis.Regular,
                    enabled = enabled,
                    onClick = { if (!selected) { haptic.tick(); onPick(p.id) } },
                ) {
                    val fg = if (selected) Color.White else GlasmioTheme.colors.content
                    Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                        SfIcon(p.symbol, null, tint = fg, size = 25.dp * scale)
                        Spacer(Modifier.height(8.dp))
                        Text(
                            stringResource(p.name), color = fg, maxLines = 1,
                            style = IosTypography.subheadline.copy(fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Medium),
                        )
                    }
                }
            }
        }
    }
}

private val SceneShape = ContinuousRoundedRectangle(24.dp)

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
