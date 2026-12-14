package org.lunaris.dolby.glass

import android.app.Activity
import android.content.Context
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.selection.selectable
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.RadioButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.currentComposer
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.graphics.vector.PathParser
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.core.view.WindowCompat
import org.lunaris.dolby.R
import org.lunaris.dolby.ui.OldUi
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel

/**
 * 界面风格（液态玻璃 / 原版）和深浅色（跟随系统 / 浅色 / 深色）。
 * 两个值存在 glass_ui 偏好里；放在全局可观察状态里，改了以后整棵界面立刻按新值重画，不用重启。
 */
object UiStyle {
    const val GLASS = 0
    const val ORIGINAL = 1

    const val THEME_SYSTEM = 0
    const val THEME_LIGHT = 1
    const val THEME_DARK = 2

    private const val PREFS = "glass_ui"
    private var loaded = false
    private val styleState = mutableIntStateOf(GLASS)
    private val themeState = mutableIntStateOf(THEME_SYSTEM)
    private val paletteState = mutableIntStateOf(PALETTE_GLASS)

    const val PALETTE_GLASS = 0
    const val PALETTE_MUSIC = 1
    val palette: Int get() = paletteState.intValue
    /** Apple Music 风格（红色主色、干净背景、粗体分组标题、迷你播放器条） */
    val music: Boolean get() = paletteState.intValue == PALETTE_MUSIC
    fun setPalette(context: Context, v: Int) {
        paletteState.intValue = v
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt("palette", v).apply()
    }

    fun load(context: Context) {
        if (loaded) return
        val p = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        styleState.intValue = p.getInt("ui_style", GLASS)
        themeState.intValue = p.getInt("theme_mode", THEME_SYSTEM)
        paletteState.intValue = p.getInt("palette", PALETTE_GLASS)
        loaded = true
    }

    val style: Int get() = styleState.intValue
    val theme: Int get() = themeState.intValue

    fun setStyle(context: Context, v: Int) {
        styleState.intValue = v
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt("ui_style", v).apply()
    }

    fun setTheme(context: Context, v: Int) {
        themeState.intValue = v
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putInt("theme_mode", v).apply()
    }
}

/** 入口：按设置选玻璃界面或原版界面，深浅色也在这里统一决定。 */
@Composable
fun DolbyRoot(dolbyVm: DolbyViewModel, eqVm: EqualizerViewModel) {
    val context = LocalContext.current
    remember { UiStyle.load(context.applicationContext) }
    val system = isSystemInDarkTheme()
    val dark = when (UiStyle.theme) {
        UiStyle.THEME_LIGHT -> false
        UiStyle.THEME_DARK -> true
        else -> system
    }
    // 强制浅色/深色时，状态栏和导航栏的图标颜色也要跟着换，不然会看不清
    val view = LocalView.current
    SideEffect {
        val window = (view.context as? Activity)?.window ?: return@SideEffect
        WindowCompat.getInsetsController(window, view).apply {
            isAppearanceLightStatusBars = !dark
            isAppearanceLightNavigationBars = !dark
        }
    }
    if (UiStyle.style == UiStyle.ORIGINAL) {
        OldTheme(dark) {
            Surface(Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.surface) {
                OldUi.navHost(dolbyVm, eqVm, currentComposer)
            }
        }
    } else {
        DolbyGlassApp(dolbyVm, eqVm, dark)
    }
}

private val labelsStyle @Composable get() = listOf(
    UiStyle.GLASS to stringResource(R.string.ui_style_glass),
    UiStyle.ORIGINAL to stringResource(R.string.ui_style_original),
)

private val labelsTheme @Composable get() = listOf(
    UiStyle.THEME_SYSTEM to stringResource(R.string.ui_theme_system),
    UiStyle.THEME_LIGHT to stringResource(R.string.ui_theme_light),
    UiStyle.THEME_DARK to stringResource(R.string.ui_theme_dark),
)

/** 玻璃界面首页“界面”分组：深色模式、风格（液态玻璃 / Apple Music）；界面风格由底栏右边的圆按钮切换。 */
@Composable
fun UiStyleGlassRows() {
    val context = LocalContext.current
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
        Text(stringResource(R.string.ui_theme_title), style = io.github.neoruaa.glasmio.core.IosTypography.body,
            color = io.github.neoruaa.glasmio.core.GlasmioTheme.colors.content)
        androidx.compose.foundation.layout.Spacer(Modifier.padding(top = 8.dp))
        PickSegmented(labelsTheme, UiStyle.theme, { UiStyle.setTheme(context, it) }, Modifier.fillMaxWidth())
    }
    androidx.compose.foundation.layout.Box(
        Modifier.fillMaxWidth().padding(start = 16.dp).height(0.5.dp)
            .background(io.github.neoruaa.glasmio.core.GlasmioTheme.colors.separator),
    )
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp)) {
        Text(stringResource(R.string.ui_palette_title), style = io.github.neoruaa.glasmio.core.IosTypography.body,
            color = io.github.neoruaa.glasmio.core.GlasmioTheme.colors.content)
        androidx.compose.foundation.layout.Spacer(Modifier.padding(top = 8.dp))
        PickSegmented(
            listOf(UiStyle.PALETTE_GLASS to stringResource(R.string.ui_palette_glass), UiStyle.PALETTE_MUSIC to stringResource(R.string.ui_palette_music)),
            UiStyle.palette, { UiStyle.setPalette(context, it) }, Modifier.fillMaxWidth(),
        )
    }
}

/**
 * 原版界面首页右上角多一个按钮（package.py 把它插到原 App 顶栏的两个按钮后面），
 * 点开是 Material 风格的对话框，可以切回液态玻璃、改深浅色。
 */
@Composable
fun OriginalStyleAction() {
    val context = LocalContext.current
    var open by remember { mutableStateOf(false) }
    IconButton(onClick = { open = true }) {
        io.github.neoruaa.glasmio.icons.SfIcon(BottomBarMetrics.ICON, stringResource(R.string.ui_style_title), tint = androidx.compose.material3.LocalContentColor.current, size = BottomBarMetrics.iconSize)
    }
    if (!open) return
    AlertDialog(
        onDismissRequest = { open = false },
        confirmButton = { TextButton(onClick = { open = false }) { Text(stringResource(android.R.string.ok)) } },
        title = { Text(stringResource(R.string.glass_appearance)) },
        text = {
            Column {
                Text(stringResource(R.string.ui_style_title), style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.primary, modifier = Modifier.padding(bottom = 4.dp))
                for ((v, label) in labelsStyle) {
                    RadioLine(label, UiStyle.style == v) { UiStyle.setStyle(context, v); if (v != UiStyle.ORIGINAL) open = false }
                }
                HorizontalDivider(Modifier.padding(vertical = 8.dp))
                Text(stringResource(R.string.ui_theme_title), style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.primary, modifier = Modifier.padding(bottom = 4.dp))
                for ((v, label) in labelsTheme) {
                    RadioLine(label, UiStyle.theme == v) { UiStyle.setTheme(context, v) }
                }
            }
        },
    )
}

@Composable
private fun RadioLine(label: String, selected: Boolean, onClick: () -> Unit) {
    Row(
        Modifier.fillMaxWidth().selectable(selected = selected, onClick = onClick).padding(vertical = 4.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        RadioButton(selected = selected, onClick = onClick)
        Text(label, style = MaterialTheme.typography.bodyLarge)
    }
}

/** Material Symbols 的 palette 图标路径（24dp）。 */
private val PaletteIcon: ImageVector by lazy {
    ImageVector.Builder("palette", 24.dp, 24.dp, 24f, 24f).addPath(
        PathParser().parsePathString(
            "M12,22C6.49,22 2,17.51 2,12S6.49,2 12,2s10,4.04 10,9c0,3.31 -2.69,6 -6,6h-1.77c-0.28,0 -0.5,0.22 -0.5,0.5 " +
                "0,0.12 0.05,0.23 0.13,0.33 0.41,0.47 0.64,1.06 0.64,1.67 0,1.38 -1.12,2.5 -2.5,2.5zM6.5,13c0.83,0 1.5,-0.67 " +
                "1.5,-1.5S7.33,10 6.5,10 5,10.67 5,11.5 5.67,13 6.5,13zM9.5,9c0.83,0 1.5,-0.67 1.5,-1.5S10.33,6 9.5,6 8,6.67 " +
                "8,7.5 8.67,9 9.5,9zM14.5,9c0.83,0 1.5,-0.67 1.5,-1.5S15.33,6 14.5,6 13,6.67 13,7.5 13.67,9 14.5,9zM17.5,13c0.83,0 " +
                "1.5,-0.67 1.5,-1.5s-0.67,-1.5 -1.5,-1.5 -1.5,0.67 -1.5,1.5 0.67,1.5 1.5,1.5z",
        ).toNodes(),
        fill = SolidColor(androidx.compose.ui.graphics.Color.Black),
    ).build()
}

/**
 * 两套界面底栏共用的尺寸：左右边距、和导航条的间距、离底部的距离、按钮图标。
 * 两边都是“导航条在左边区域居中 + 右边一个和导航条等高的圆按钮”，按钮落在屏幕上同一个位置。
 */
object BottomBarMetrics {
    val side = 16.dp
    /** 和 iOS 26 标签栏与旁边圆钮的间距一致 */
    val gap = 8.dp
    /** 原版导航条上下各带 16dp 的外边距（FloatingToolbarDefaults.ScreenOffset），玻璃底栏也离底 16dp，两边等高 */
    val bottom = 16.dp
    /** 切换界面的图标：两套界面用同一个（三层叠起的方块，表示换一层界面） */
    const val ICON = "square.3.layers.3d"
    val iconSize = 22.dp
}

/**
 * 原版界面的底栏：原来的悬浮导航条和一个圆形“切回 iOS 风格”按钮放进同一行
 * （package.py 把原 App 里画底栏的那一句换成调这里）。
 * 原导航条自己上下各留 16dp，所以这里不再加底部边距；按钮和导航条（64dp）等高、上下居中。
 */
@Composable
fun OriginalNavBar(route: String, onSelect: (String) -> Unit) {
    val context = LocalContext.current
    val haptic = rememberHaptics()
    Row(
        Modifier.fillMaxWidth().padding(horizontal = BottomBarMetrics.side),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        OldUi.toolbar(route, onSelect, Modifier.weight(1f), currentComposer)
        androidx.compose.foundation.layout.Spacer(Modifier.width(BottomBarMetrics.gap))
        Surface(
            onClick = { haptic.confirm(); UiStyle.setStyle(context, UiStyle.GLASS) },
            shape = androidx.compose.foundation.shape.CircleShape,
            color = MaterialTheme.colorScheme.primaryContainer,
            contentColor = MaterialTheme.colorScheme.onPrimaryContainer,
            shadowElevation = 6.dp,
            modifier = Modifier.size(64.dp),
        ) {
            androidx.compose.foundation.layout.Box(contentAlignment = Alignment.Center) {
                io.github.neoruaa.glasmio.icons.SfIcon(
                    BottomBarMetrics.ICON, stringResource(R.string.ui_back_to_glass),
                    tint = MaterialTheme.colorScheme.onPrimaryContainer, size = BottomBarMetrics.iconSize,
                )
            }
        }
    }
}
