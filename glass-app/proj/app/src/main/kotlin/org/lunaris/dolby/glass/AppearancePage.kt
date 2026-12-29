package org.lunaris.dolby.glass

import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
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
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import kotlin.math.roundToInt
import org.lunaris.dolby.R

/** “外观”页（从首页推入）：深浅色和风格、玻璃、底栏、切到原版界面。都是设一次就很少再动的。 */
@Composable
fun AppearancePage(
    transparency: Int,
    onTransparencyChange: (Int) -> Unit,
    onTransparencyCommit: () -> Unit,
    onCrop: () -> Unit,
    onBack: () -> Unit,
) {
    val context = LocalContext.current
    val haptic = rememberHaptics()
    SubPage(title = stringResource(R.string.glass_appearance), onBack = onBack) {
        item { GlassGroup { UiStyleGlassRows() } }

        item { SectionHeader(stringResource(R.string.bg_section)) }
        item { GlassGroup { BackgroundRows(onCrop) } }
        item { Footer(stringResource(if (BackgroundImage.on) R.string.bg_hint_on else R.string.bg_hint)) }
        if (BackgroundImage.on) item { DestructiveRow(stringResource(R.string.bg_remove)) { BackgroundImage.remove(context) } }

        item { SectionHeader(stringResource(R.string.appearance_glass)) }
        item {
            GlassGroup {
                LookSlider(
                    stringResource(R.string.glass_transparency), "$transparency%", transparency, 100,
                    stringResource(R.string.glass_frosted), stringResource(R.string.glass_clear), onTransparencyChange, onTransparencyCommit, first = true,
                )
                val glow = LocalGlow.current
                if (glow != null) LookSlider(
                    stringResource(R.string.glass_glow), "${glow.value}%", glow.value, 100,
                    stringResource(R.string.glass_glow_off), stringResource(R.string.glass_glow_bright), { glow.value = it }, { glow.commit() },
                )
            }
        }
        item { Footer(stringResource(R.string.glass_hint)) }

        dockItems(context)

        item { SectionHeader(stringResource(R.string.ui_style_title)) }
        item {
            GlassGroup {
                ActionRow(stringResource(R.string.ui_switch_original), BottomBarMetrics.ICON, {
                    haptic.confirm()
                    UiStyle.setStyle(context, UiStyle.ORIGINAL)
                }, first = true, tint = TileColors.device)
            }
        }
        item { Footer(stringResource(R.string.ui_style_hint)) }
        item {
            val version = remember { runCatching { context.packageManager.getPackageInfo(context.packageName, 0).versionName }.getOrNull() }
            if (version != null) Footer(stringResource(R.string.app_version, version))
        }
    }
}

/** 底栏的设置：上面一小块是真的底栏，调的时候直接看效果。 */
private fun androidx.compose.foundation.lazy.LazyListScope.dockItems(context: android.content.Context) {
    item { SectionHeader(stringResource(R.string.dock_section)) }
    item {
        GlassGroup {
            DockPreview()
            PickSegmented(
                items = listOf(true to stringResource(R.string.dock_clear), false to stringResource(R.string.dock_regular)),
                value = DockPrefs.clear,
                onPick = { DockPrefs.clear = it; DockPrefs.commit(context) },
                modifier = Modifier.fillMaxWidth().padding(16.dp),
            )
            LookSlider(
                stringResource(R.string.dock_diffusion), "${DockPrefs.diffusion}%", DockPrefs.diffusion, 100,
                stringResource(R.string.glass_clear), stringResource(R.string.glass_frosted), { DockPrefs.diffusion = it }, { DockPrefs.commit(context) },
            )
            LookSlider(
                stringResource(R.string.dock_lift), "${DockPrefs.lift} dp", DockPrefs.lift, DockPrefs.MAX_LIFT, null, null,
                { DockPrefs.lift = it }, { DockPrefs.commit(context) },
            )
            SwitchRow(
                stringResource(R.string.dock_minimize), stringResource(R.string.dock_minimize_hint), "arrow.down.right.and.arrow.up.left",
                TileColors.apps, DockPrefs.minimize, { DockPrefs.minimize = it; DockPrefs.commit(context) },
            )
            ActionRow(
                stringResource(R.string.dock_reset), "arrow.counterclockwise", { DockPrefs.reset(context) },
                tint = TileColors.leveler, enabled = !DockPrefs.isDefault,
            )
        }
    }
}

/** 名字和数值一行，下面是滑杆；[low]、[high] 写在两头，说明往哪边拖是什么 */
@Composable
fun LookSlider(
    title: String, shown: String, value: Int, max: Int, low: String?, high: String?,
    onChange: (Int) -> Unit, onDone: () -> Unit, first: Boolean = false,
) {
    val c = GlasmioTheme.colors
    if (!first) Box(Modifier.fillMaxWidth().padding(start = 16.dp).height(0.5.dp).background(c.separator))
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
        Row(Modifier.fillMaxWidth().clearAndSetSemantics {}, verticalAlignment = Alignment.CenterVertically) {
            Text(title, style = IosTypography.body, color = c.content, modifier = Modifier.weight(1f))
            Text(shown, style = IosTypography.body.copy(fontFeatureSettings = "tnum"), color = c.secondaryContent)
        }
        Spacer(Modifier.height(6.dp))
        LiquidSlider(
            value = value.toFloat(),
            onValueChange = { onChange(it.roundToInt()) },
            valueRange = 0f..max.toFloat(),
            onValueChangeFinished = onDone,
            modifier = Modifier.fillMaxWidth().semantics { contentDescription = title; stateDescription = shown },
        )
        if (low != null && high != null) Row(Modifier.fillMaxWidth().padding(top = 2.dp).clearAndSetSemantics {}) {
            Text(low, style = IosTypography.caption1, color = c.secondaryContent, modifier = Modifier.weight(1f))
            Text(high, style = IosTypography.caption1, color = c.secondaryContent)
        }
    }
}

/** 底栏预览：后面垫几块颜色，才看得出折射和透过来多少；可以点、可以拖，不会真的切页。 */
@Composable
private fun DockPreview() {
    val dark = GlasmioTheme.colors.isDark
    val source = rememberLayerBackdrop()
    var tab by remember { mutableStateOf(Tab.Home) }
    val tabs = listOf(
        DockTab(Tab.Home, stringResource(R.string.home_tab), Tab.Home.symbol),
        DockTab(Tab.Equalizer, stringResource(R.string.equalizer), Tab.Equalizer.symbol),
        DockTab(Tab.Music, stringResource(R.string.music_tab), Tab.Music.symbol),
        DockTab(Tab.Advanced, stringResource(R.string.advanced), Tab.Advanced.symbol),
    )
    Box(Modifier.fillMaxWidth().height(132.dp).clipToBounds()) {
        Box(Modifier.fillMaxSize().layerBackdrop(source)) {
            Row(Modifier.fillMaxSize().background(if (dark) Color(0xFF101014) else Color.White)) {
                for (c in listOf(TileColors.treble, TileColors.accent, TileColors.surround, TileColors.mid)) {
                    Box(Modifier.weight(1f).fillMaxHeight().padding(horizontal = 6.dp).padding(top = 72.dp).background(c))
                }
            }
            Text(
                stringResource(R.string.dock_preview), style = IosTypography.body, color = if (dark) Color.White else Color.Black,
                modifier = Modifier.align(Alignment.TopStart).padding(start = 16.dp, top = 12.dp),
            )
        }
        LiquidDock(
            tabs = tabs, selected = tab, onSelect = { tab = it }, onReselect = {},
            compact = { 0f }, onExpand = {}, backdrop = source,
            modifier = Modifier.align(Alignment.TopCenter).padding(top = 46.dp).fillMaxWidth().padding(horizontal = 14.dp),
        )
    }
}
