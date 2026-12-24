package org.lunaris.dolby.glass

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.glass.GlasmioBackdropHost
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedListPage
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl
import io.github.neoruaa.glasmio.ui.GlasmioSlider
import kotlin.math.roundToInt
import org.lunaris.dolby.R

private enum class GlassPreset(val value: Int) { Frosted(15), Standard(50), Clear(85) }

/** “外观”页（从首页推入）：深浅色和风格、玻璃透明度和柔光、切到原版界面。都是设一次就很少再动的。 */
@Composable
fun AppearancePage(
    transparency: Int,
    onTransparencyChange: (Int) -> Unit,
    onTransparencyCommit: () -> Unit,
    onBack: () -> Unit,
) {
    val context = LocalContext.current
    val dark = GlasmioTheme.colors.isDark
    val haptic = rememberHaptics()
    GlasmioBackdropHost(
        modifier = Modifier.fillMaxSize(),
        sampledContent = { AmbientBackground(dark) },
        overlayContent = {
            Box(Modifier.fillMaxSize()) {
                AmbientBackground(dark)
                GlasmioPinnedListPage(
                    title = stringResource(R.string.glass_appearance),
                    onNavigateBack = onBack,
                    navigateBackContentDescription = stringResource(R.string.appearance_back),
                    // 这一页没有底栏，只让开系统导航条
                    bottomPadding = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding() + 24.dp,
                    backgroundColor = Color.Transparent,
                ) {
                    item { GlassGroup { UiStyleGlassRows() } }

                    item { SectionHeader(stringResource(R.string.appearance_glass)) }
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
                            Box(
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

                    dockItems(context)

                    item { SectionHeader(stringResource(R.string.ui_style_title)) }
                    item {
                        GlassGroup {
                            GlasmioListRow(
                                title = stringResource(R.string.ui_switch_original),
                                leading = { IconTile(BottomBarMetrics.ICON, TileColors.device) },
                                onClick = {
                                    haptic.confirm()
                                    UiStyle.setStyle(context, UiStyle.ORIGINAL)
                                },
                                showTopSeparator = false,
                            )
                        }
                    }
                    item { GlasmioGroupedTableFooter(stringResource(R.string.ui_style_hint)) }
                }
            }
        },
    )
}

/** 底栏的设置：上面一小块是真的底栏，调的时候直接看效果。 */
private fun androidx.compose.foundation.lazy.LazyListScope.dockItems(context: android.content.Context) {
    item { SectionHeader(stringResource(R.string.dock_section)) }
    item {
        GlassGroup {
            DockPreview()
            Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
                Text(stringResource(R.string.dock_material), style = IosTypography.body, color = GlasmioTheme.colors.content)
                Spacer(Modifier.height(8.dp))
                PickSegmented(
                    items = listOf(true to stringResource(R.string.dock_clear), false to stringResource(R.string.dock_regular)),
                    value = DockPrefs.clear,
                    onPick = { DockPrefs.clear = it; DockPrefs.commit(context) },
                    modifier = Modifier.fillMaxWidth(),
                )
            }
            DockSlider(R.string.dock_diffusion, "${DockPrefs.diffusion}%", DockPrefs.diffusion, 100, { DockPrefs.diffusion = it }) { DockPrefs.commit(context) }
            DockSlider(R.string.dock_lift, "${DockPrefs.lift} dp", DockPrefs.lift, DockPrefs.MAX_LIFT, { DockPrefs.lift = it }) { DockPrefs.commit(context) }
            SwitchRow(
                stringResource(R.string.dock_adaptive), stringResource(R.string.dock_adaptive_hint),
                "circle.lefthalf.filled", TileColors.surround, DockPrefs.adaptive,
                { DockPrefs.adaptive = it; DockPrefs.commit(context) },
            )
            GlasmioListRow(
                title = stringResource(R.string.dock_reset),
                leading = { IconTile("arrow.counterclockwise", TileColors.leveler) },
                onClick = { DockPrefs.reset(context) },
                enabled = !DockPrefs.isDefault,
            )
        }
    }
    item { GlasmioGroupedTableFooter(stringResource(R.string.dock_diffusion_hint) + stringResource(R.string.dock_lift_hint)) }
}

@Composable
private fun DockSlider(title: Int, shown: String, value: Int, max: Int, onChange: (Int) -> Unit, onDone: () -> Unit) {
    Box(Modifier.fillMaxWidth().padding(start = 16.dp).height(0.5.dp).background(GlasmioTheme.colors.separator))
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Text(stringResource(title), style = IosTypography.body, color = GlasmioTheme.colors.content, modifier = Modifier.weight(1f))
            Text(shown, style = IosTypography.body, color = GlasmioTheme.colors.secondaryContent)
        }
        Spacer(Modifier.height(8.dp))
        GlasmioSlider(
            value = value.toFloat(),
            onValueChange = { onChange(it.roundToInt()) },
            valueRange = 0f..max.toFloat(),
            onValueChangeFinished = onDone,
            modifier = Modifier.fillMaxWidth(),
        )
    }
}

/** 底栏预览：后面垫几块颜色和一行字，才看得出折射；可以点、可以拖，不会真的切页。 */
@Composable
private fun DockPreview() {
    val dark = GlasmioTheme.colors.isDark
    val source = rememberLayerBackdrop()
    var tab by remember { mutableStateOf(Tab.Home) }
    val tabs = listOf(
        DockTab(Tab.Home, stringResource(R.string.home_tab), "waveform"),
        DockTab(Tab.Equalizer, stringResource(R.string.equalizer), "music.note.list"),
        DockTab(Tab.Music, stringResource(R.string.music_tab), "music.note"),
        DockTab(Tab.Advanced, stringResource(R.string.advanced), "gearshape"),
    )
    Box(Modifier.fillMaxWidth().height(116.dp).clipToBounds()) {
        Box(Modifier.fillMaxSize().layerBackdrop(source)) {
            Row(Modifier.fillMaxSize().background(if (dark) Color(0xFF101014) else Color.White)) {
                for (c in listOf(TileColors.treble, TileColors.accent, TileColors.surround, TileColors.mid)) {
                    Box(Modifier.weight(1f).fillMaxHeight().padding(horizontal = 6.dp).padding(top = 80.dp).background(c))
                }
            }
            Text(
                stringResource(R.string.dock_preview), style = IosTypography.body, maxLines = 1,
                color = if (dark) Color.White else Color.Black,
                modifier = Modifier.align(Alignment.TopStart).padding(start = 14.dp, top = 56.dp),
            )
        }
        LiquidDock(
            tabs = tabs, selected = tab, onSelect = { tab = it }, onReselect = {},
            compact = { 0f }, onExpand = {}, backdrop = source,
            modifier = Modifier.align(Alignment.Center).fillMaxWidth().padding(horizontal = 14.dp),
        )
    }
}
