package org.lunaris.dolby.glass

import androidx.compose.foundation.lazy.rememberLazyListState

import androidx.compose.foundation.lazy.LazyListState

import androidx.compose.runtime.LaunchedEffect

import android.app.Activity
import android.app.Application
import android.os.Bundle
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringArrayResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.navigationBars
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedListPage
import io.github.neoruaa.glasmio.ui.GlasmioGroupedList
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.flow.StateFlow
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.DolbyUiState
import org.lunaris.dolby.headtrack.HeadTrackController
import org.lunaris.dolby.info.AudioInfo
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel

/** 低音曲线：0 均衡 / 1 超低音增强 / 2 冲击力（dolby_bass_curve_values）。 */
private val BassCurves = listOf(0, 1, 2)

/** 响度平衡强度（dolby_volume_leveler_strength_values）。 */
private val LevelerAmounts = listOf(0, 1, 3, 6, 10)

/**
 * “高级”页的玻璃版，内容和原 App 的高级页一致：
 * 低音（含曲线）、高音、中音、对白增强、虚拟环绕、响度平衡；“动态”场景下只显示提示。
 * 末尾两项是这个移植版加的：通知显示音频信息、始终显示头部追踪页。
 */
@Composable
fun AdvancedPage(vm: DolbyViewModel, onHeadTrackTabChanged: () -> Unit, listState: LazyListState = rememberLazyListState()) {
    val state by vm.uiState.collectAsStateWithLifecycle()
    @Suppress("UNCHECKED_CAST")
    val repoProfile by (vm.currentProfile as StateFlow<Int>).collectAsStateWithLifecycle()
    LaunchedEffect(repoProfile) { vm.loadSettings() }   // 场景变了就重新加载设置
    val context = LocalContext.current
    val bottom = pageBottomPadding(WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding())
    val curveNames = stringArrayResource(R.array.dolby_bass_curve_entries)
    val levelerNames = stringArrayResource(R.array.dolby_volume_leveler_strength_entries)

    // 通知权限可能在系统弹窗里改，回到页面时重新看一下
    var audioInfo by remember { mutableIntStateOf(audioInfoState(context)) }
    DisposableEffect(context) {
        val app = context.applicationContext as Application
        val cb = object : Application.ActivityLifecycleCallbacks {
            override fun onActivityResumed(a: Activity) { audioInfo = audioInfoState(a); AudioInfo.resumed() }
            override fun onActivityCreated(a: Activity, b: Bundle?) {}
            override fun onActivityStarted(a: Activity) {}
            override fun onActivityPaused(a: Activity) {}
            override fun onActivityStopped(a: Activity) {}
            override fun onActivitySaveInstanceState(a: Activity, b: Bundle) {}
            override fun onActivityDestroyed(a: Activity) {}
        }
        app.registerActivityLifecycleCallbacks(cb)
        onDispose { app.unregisterActivityLifecycleCallbacks(cb) }
    }
    var htAlways by remember { mutableStateOf(HeadTrackController.get(context).isAlwaysShow) }

    val audioInfoTitle = stringResource(R.string.audio_info_title)
    val audioInfoSummary = stringResource(
        if (audioInfo == 2) R.string.audio_info_need_permission else R.string.audio_info_summary,
    )

    GlasmioPinnedListPage(
        title = stringResource(R.string.advanced),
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
        val on = settings.enabled
        // 以加载出的设置为准（仓库实时值刚启动时是 0，见 HomePage）
        val liveProfile = settings.currentProfile

        if (liveProfile == 0) {
            item { SectionHeader(stringResource(R.string.dolby_category_settings)) }
            item { GlasmioGroupedTableFooter(stringResource(R.string.dolby_adv_settings_footer)) }
        } else {
            // 低音 / 高音 / 中音
            item { SectionHeader(stringResource(R.string.dolby_category_settings)) }
            item {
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
                            resetKey = liveProfile,
                            modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp),
                        )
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
                }
            }

            // 对白增强
            item { SectionHeader(stringResource(R.string.dolby_dialogue_enhancement_section)) }
            item {
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_dialogue_enhancer), stringResource(R.string.dolby_dialogue_enhancer_summary),
                        "bubble.left.and.bubble.right.fill", TileColors.dialogue, ps.dialogueEnhancerEnabled,
                        { vm.setDialogueEnhancer(it) }, first = true, enabled = on,
                    )
                    Reveal(ps.dialogueEnhancerEnabled) {
                        LevelSlider(
                            stringResource(R.string.dolby_dialogue_enhancer_dolby_strength), ps.dialogueEnhancerAmount, 1..12,
                            { vm.setDialogueEnhancerAmount(it) }, on,
                        )
                    }
                }
            }

            // 虚拟环绕：外放和耳机各一套
            item { SectionHeader(stringResource(R.string.dolby_surround_virtualizer_section)) }
            item {
                GlassGroup {
                    if (ui.isOnSpeaker) {
                        SwitchRow(
                            stringResource(R.string.dolby_spk_virtualizer), stringResource(R.string.dolby_spk_virtualizer_summary),
                            "hifispeaker.2.fill", TileColors.surround, ps.speakerVirtualizerEnabled,
                            { vm.setSpeakerVirtualizer(it) }, first = true, enabled = on,
                        )
                    } else {
                        SwitchRow(
                            stringResource(R.string.dolby_hp_virtualizer), stringResource(R.string.dolby_hp_virtualizer_summary),
                            "airpods.gen3", TileColors.surround, ps.headphoneVirtualizerEnabled,
                            { vm.setHeadphoneVirtualizer(it) }, first = true, enabled = on,
                        )
                        Reveal(ps.headphoneVirtualizerEnabled) {
                            LevelSlider(
                                stringResource(R.string.dolby_hp_virtualizer_dolby_strength), ps.stereoWideningAmount, 4..64,
                                { vm.setStereoWidening(it) }, on,
                            )
                        }
                    }
                }
            }

            // 响度平衡
            item { SectionHeader(stringResource(R.string.dolby_volume_leveler_section)) }
            item {
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_volume_leveler), stringResource(R.string.dolby_volume_leveler_summary),
                        "gauge.medium", TileColors.leveler, settings.volumeLevelerEnabled,
                        { vm.setVolumeLeveler(it) }, first = true, enabled = on,
                    )
                    Reveal(settings.volumeLevelerEnabled) {
                        GlasmioListRow(
                            title = stringResource(R.string.dolby_volume_leveler_strength),
                            leading = { IconTile("dial.medium.fill", TileColors.leveler) },
                            enabled = on,
                        )
                        PickSegmented(
                            items = LevelerAmounts.mapIndexed { i, v -> v to levelerNames.getOrElse(i) { v.toString() } },
                            value = settings.volumeLevelerAmount,
                            onPick = { vm.setVolumeLevelerAmount(it) },
                            enabled = on,
                            resetKey = liveProfile,
                            modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp),
                        )
                    }
                }
            }
        }

        // 原模块 1.3.2 起：没有对象的 AC4（IMS）设置
        item { Ac4Section() }
        // 原模块 1.4.0 起：手机自带耳机空间音频的头部模型
        item { HrirSection() }

        // 移植版附加：音频信息通知、头部追踪页
        item { SectionHeader(stringResource(R.string.extras_section)) }
        item {
            GlassGroup {
                SwitchRow(
                    audioInfoTitle, audioInfoSummary, "bell.badge.fill", TileColors.accent, audioInfo != 0,
                    { on2 ->
                        AudioInfo.setEnabled(context, on2)
                        audioInfo = audioInfoState(context)
                    },
                    first = true,
                )
                SwitchRow(
                    stringResource(R.string.ht_always_title), stringResource(R.string.ht_always_summary),
                    "rotate.3d", TileColors.surround, htAlways,
                    { on2 ->
                        HeadTrackController.get(context).setAlwaysShow(on2)
                        htAlways = on2
                        onHeadTrackTabChanged()
                    },
                )
            }
        }
    }
}

/** 0 关 / 1 开 / 2 开着但还没允许通知。 */
private fun audioInfoState(c: android.content.Context): Int =
    if (!AudioInfo.isEnabled(c)) 0 else if (AudioInfo.canNotify(c)) 1 else 2
