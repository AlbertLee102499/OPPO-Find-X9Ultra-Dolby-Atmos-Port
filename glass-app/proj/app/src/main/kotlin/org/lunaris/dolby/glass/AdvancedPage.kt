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
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedListPage
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.flow.StateFlow
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.DolbyUiState
import org.lunaris.dolby.headtrack.HeadTrackController
import org.lunaris.dolby.info.AudioInfo
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel

/** 响度平衡五档的档位号（dolby_volume_leveler_strength_values）；每档的实际参数在原 App 包里的 LevelerTuning。 */
private val LevelerAmounts = listOf(0, 1, 3, 6, 10)

/**
 * “高级”页：高音、中音、响度平衡；“动态”场景下只显示提示。
 * 原 App 高级页里的低音（含曲线）、对白增强、虚拟环绕在首页，不在两处各放一份。
 * 末尾两项是这个移植版加的：通知显示音频信息、始终显示头部追踪页。
 */
@Composable
fun AdvancedPage(vm: DolbyViewModel, onHeadTrackTabChanged: () -> Unit, listState: LazyListState = rememberLazyListState()) {
    val state by vm.uiState.collectAsStateWithLifecycle()
    @Suppress("UNCHECKED_CAST")
    val repoProfile by (vm.currentProfile as StateFlow<Int>).collectAsStateWithLifecycle()
    LaunchedEffect(repoProfile) { vm.loadSettings() }   // 场景变了就重新加载设置
    val context = LocalContext.current
    val bottom = pageBottomPadding()
    val levelerNames = stringArrayResource(R.array.dolby_volume_leveler_strength_entries)
    val levelerDescs = stringArrayResource(R.array.leveler_strength_desc)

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
            // 高音 / 中音
            item { SectionHeader(stringResource(R.string.dolby_category_settings)) }
            item {
                GlassGroup {
                    SwitchRow(
                        stringResource(R.string.dolby_treble_enhancer), stringResource(R.string.dolby_treble_enhancer_summary),
                        "sparkles", TileColors.treble, ps.trebleLevel > 0, { vm.setTrebleLevel(if (it) 30 else 0) },
                        first = true, enabled = on,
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
                            subtitle = levelerDescs.getOrNull(LevelerAmounts.indexOf(settings.volumeLevelerAmount)),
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
        // 原模块 1.7.0 起：游戏杜比全景声只对名单里的游戏放行
        item { GameSection() }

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
