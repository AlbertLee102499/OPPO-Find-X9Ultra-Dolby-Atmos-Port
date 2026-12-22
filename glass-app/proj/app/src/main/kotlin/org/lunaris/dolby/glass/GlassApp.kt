package org.lunaris.dolby.glass

import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.currentComposer
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.saveable.rememberSaveableStateHolder
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.nestedscroll.NestedScrollConnection
import androidx.compose.ui.input.nestedscroll.NestedScrollSource
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.Velocity
import androidx.compose.ui.unit.dp
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.glasmioColorScheme
import io.github.neoruaa.glasmio.glass.GlasmioBackdropHost
import io.github.neoruaa.glasmio.glass.glassBackdropSource
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.trackBackdropPosition
import io.github.neoruaa.glasmio.icons.SfSymbol
import io.github.neoruaa.glasmio.scaffold.GlasmioNavigationBarWithTrailingItem
import io.github.neoruaa.glasmio.ui.GlasmioTabItem
import kotlinx.coroutines.launch
import org.lunaris.dolby.R
import org.lunaris.dolby.ui.OldUi
import org.lunaris.dolby.ui.viewmodel.AppProfileViewModel
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel

/** 原页面里会跳转的两个路由，名字要和原 App 一致。 */
private const val ROUTE_MAIN = "main_pager"
private const val ROUTE_APP_PROFILES = "app_profiles"
const val ROUTE_IMPORT_EXPORT = "import_export"

/** 四个页面；Style 是底栏右边独立的圆钮（切到原版界面），不是页面。 */
enum class Tab { Home, Equalizer, Music, Advanced, Tracking, Style }

@Composable
fun DolbyGlassApp(dolbyVm: DolbyViewModel, eqVm: EqualizerViewModel, dark: Boolean) {
    val context = LocalContext.current
    val prefs = remember { GlassPrefs(context.applicationContext) }
    var transparency by remember { mutableIntStateOf(prefs.transparency) }
    val glow = remember { GlowState(context.applicationContext) }
    // Apple Music 风格：主色换成 Apple Music 红（标签栏选中、滑杆、勾选、选中的场景块都跟着变）
    val accent = if (UiStyle.music) MusicStyle.red(dark) else (if (dark) Color(0xFF0091FF) else Color(0xFF0088FF))
    GlasmioTheme(
        isDark = dark,
        colorScheme = remember(dark, accent) { glasmioColorScheme(dark, accent) },
        appearance = GlassAppearance(glassDiffusion = GlassPrefs.diffusion(transparency)),
    ) {
        CompositionLocalProvider(LocalGlow provides glow) {
            val nav = rememberNavController()
            // 进子页面像 iOS 的推入：新页从右边滑进来，底下那页往左让开三分之一并稍微变暗；返回时反过来。
            // 系统返回手势（预测性返回）拖动时，同一套动画跟着手指走。
            val push = tween<IntOffset>(IosMotion.PUSH_MILLIS, easing = IosMotion.pushEasing)
            val dim = tween<Float>(IosMotion.PUSH_MILLIS, easing = IosMotion.pushEasing)
            NavHost(
                nav, startDestination = ROUTE_MAIN,
                enterTransition = { slideInHorizontally(push) { it } },
                exitTransition = { slideOutHorizontally(push) { -it / 3 } + fadeOut(dim, targetAlpha = 0.7f) },
                popEnterTransition = { slideInHorizontally(push) { -it / 3 } + fadeIn(dim, initialAlpha = 0.7f) },
                popExitTransition = { slideOutHorizontally(push) { it } },
            ) {
                composable(ROUTE_MAIN) {
                    MainShell(
                        dolbyVm = dolbyVm,
                        eqVm = eqVm,
                        nav = nav,
                        transparency = transparency,
                        onTransparencyChange = { transparency = it },
                        onTransparencyCommit = { prefs.transparency = transparency },
                    )
                }
                composable(ROUTE_APP_PROFILES) {
                    val vm: AppProfileViewModel = viewModel()
                    OldTheme(dark) { OldUi.appProfileScreen(vm, nav, currentComposer) }
                }
                composable(ROUTE_IMPORT_EXPORT) {
                    OldTheme(dark) { OldUi.importExportScreen(eqVm, nav, currentComposer) }
                }
            }
        }
    }
}

/** 原 App 的主题（原页面按它的配色画）。 */
@Composable
fun OldTheme(dark: Boolean, content: @Composable () -> Unit) {
    OldUi.theme(dark, content, currentComposer)
}

/**
 * 标签栏随滚动收起展开（iOS 26 / Apple Music 的做法）：往下翻内容时收成左下角一个小圆钮，
 * 往上翻、拉到顶、点小圆钮、换页时展开。滚动时背景暂停流动，帧留给列表和玻璃。
 */
private class TabBarMinimizer(
    private val scope: kotlinx.coroutines.CoroutineScope,
    private val progress: androidx.compose.animation.core.Animatable<Float, androidx.compose.animation.core.AnimationVector1D>,
    private val threshold: Float,
) : NestedScrollConnection {
    private var acc = 0f

    fun expand() = animate(0f)
    private fun minimize() = animate(1f)
    private fun animate(target: Float) {
        if (progress.targetValue == target) return
        scope.launch { progress.animateTo(target, IosMotion.snappy(0.001f)) }
    }

    /** dy：内容位移，负数是往下翻（内容往上走） */
    fun onScrolled(dy: Float) {
        if (dy == 0f) return
        AmbientClock.hold()
        if ((dy < 0f) != (acc < 0f)) acc = 0f
        acc += dy
        if (acc <= -threshold) { minimize(); acc = 0f } else if (acc >= threshold) { expand(); acc = 0f }
    }

    /** 头部追踪页是原 App 的 ScrollView：scrollY 增加 = 往下翻 */
    fun onViewScrolled(deltaScrollY: Int) = onScrolled(-deltaScrollY.toFloat())

    override fun onPostScroll(consumed: Offset, available: Offset, source: NestedScrollSource): Offset {
        if (consumed.y != 0f) onScrolled(consumed.y)
        else if (available.y > 0f) expand()   // 已经在顶上还往下拉
        if (consumed.x != 0f) AmbientClock.hold()
        return Offset.Zero
    }

    override suspend fun onPreFling(available: Velocity): Velocity {
        AmbientClock.hold()
        return Velocity.Zero
    }
}

@Composable
private fun MainShell(
    dolbyVm: DolbyViewModel,
    eqVm: EqualizerViewModel,
    nav: NavController,
    transparency: Int,
    onTransparencyChange: (Int) -> Unit,
    onTransparencyCommit: () -> Unit,
) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    val haptic = rememberHaptics()
    var tab by rememberSaveable { mutableStateOf(Tab.Home) }
    // “始终显示头部追踪页”开关改了以后重新判断底栏要不要这一页
    var headTrackVersion by remember { mutableIntStateOf(0) }
    val trackingVisible = headTrackVersion.let { OldUi.headTrackVisible() }
    LaunchedEffect(trackingVisible) {
        if (!trackingVisible && tab == Tab.Tracking) tab = Tab.Home
    }
    // 头部追踪页离开时要停掉传感器和动画
    OldUi.headTrackSelected(tab == Tab.Tracking, currentComposer)

    val items = buildList {
        add(GlasmioTabItem(Tab.Home, stringResource(R.string.home_tab), SfSymbol.Waveform))
        add(GlasmioTabItem(Tab.Equalizer, stringResource(R.string.equalizer), SfSymbol.MusicNoteList))
        add(GlasmioTabItem(Tab.Music, stringResource(R.string.music_tab), SfSymbol.MusicNote))
        add(GlasmioTabItem(Tab.Advanced, stringResource(R.string.advanced), SfSymbol.Gearshape))
        if (trackingVisible) add(GlasmioTabItem(Tab.Tracking, stringResource(R.string.tracking_tab), SfSymbol.RadioWaves))
    }

    // 每页各自记住滚动位置（iOS 切标签再回来还在原处）；再点一次当前标签滚回顶部
    val homeList = rememberLazyListState()
    val eqList = rememberLazyListState()
    val advList = rememberLazyListState()
    val musicList = rememberLazyListState()
    var trackingTop by remember { mutableIntStateOf(0) }

    val compact = remember { androidx.compose.animation.core.Animatable(0f) }
    val density = androidx.compose.ui.platform.LocalDensity.current
    val minimizer = remember(scope, density) { TabBarMinimizer(scope, compact, with(density) { 28.dp.toPx() }) }

    fun select(t: Tab) {
        if (t == Tab.Style) {
            haptic.confirm()
            UiStyle.setStyle(context, UiStyle.ORIGINAL)
            return
        }
        if (t != tab) {
            tab = t
            minimizer.expand()
        }
    }
    fun reselect(t: Tab) {
        minimizer.expand()
        val list: LazyListState? = when (t) {
            Tab.Home -> homeList
            Tab.Equalizer -> eqList
            Tab.Advanced -> advList
            Tab.Music -> musicList
            else -> null
        }
        if (list != null) scope.launch { list.animateScrollToItem(0) } else if (t == Tab.Tracking) trackingTop++
    }

    AmbientClockDriver(UiStyle.music)
    val pages = rememberSaveableStateHolder()

    GlasmioBackdropHost(
        modifier = Modifier.fillMaxSize(),
        sampledContent = { AmbientBackground(GlasmioTheme.colors.isDark) },
        overlayContent = {
            // 页面单独录一层，底栏玻璃折射的是页面内容；页面里的玻璃控件仍然取背景，不会自己采自己
            val pageBackdrop = rememberLayerBackdrop()
            Box(Modifier.fillMaxSize()) {
                Box(
                    Modifier
                        .fillMaxSize()
                        .glassBackdropSource(pageBackdrop)
                        .trackBackdropPosition(pageBackdrop)
                        .nestedScroll(minimizer),
                ) {
                    // 页面层自己也画一遍背景：页面没内容的地方（页尾、空白页）底栏折射到的是背景，不是透明黑
                    AmbientBackground(GlasmioTheme.colors.isDark)
                    // iOS 切标签不做过场：内容直接换（各页状态保留），标签栏里的玻璃选中块自己滑过去
                    pages.SaveableStateProvider(tab.name) {
                        when (tab) {
                            Tab.Home -> HomePage(
                                vm = dolbyVm,
                                transparency = transparency,
                                onTransparencyChange = onTransparencyChange,
                                onTransparencyCommit = onTransparencyCommit,
                                onOpenAppProfiles = { nav.navigate(ROUTE_APP_PROFILES) },
                                onOpenAdvanced = { select(Tab.Advanced) },
                                listState = homeList,
                            )
                            Tab.Equalizer -> EqualizerPage(
                                vm = eqVm,
                                onImportExport = { nav.navigate(ROUTE_IMPORT_EXPORT) },
                                listState = eqList,
                            )
                            Tab.Music -> MusicPage(listState = musicList)
                            Tab.Advanced -> AdvancedPage(
                                vm = dolbyVm,
                                onHeadTrackTabChanged = { headTrackVersion++ },
                                listState = advList,
                            )
                            Tab.Tracking -> TrackingPage(
                                selected = true,
                                scrollToTop = trackingTop,
                                onScrolled = { minimizer.onViewScrolled(it) },
                            )
                            Tab.Style -> Unit
                        }
                    }
                }
                // 液态玻璃 Dock：选中块可以按住左右拖、松手吸附；右边独立圆钮切界面；往下翻收成小圆钮
                LiquidDock(
                    tabs = items.map { DockTab(it.key, it.label, it.symbol.systemName) },
                    selected = tab,
                    onSelect = { select(it) },
                    onReselect = { reselect(it) },
                    trailingSymbol = BottomBarMetrics.ICON,
                    trailingDescription = stringResource(R.string.ui_style_original),
                    onTrailing = { select(Tab.Style) },
                    compact = { compact.value },
                    onExpand = { minimizer.expand() },
                    backdrop = pageBackdrop,
                    modifier = Modifier
                        .align(Alignment.BottomCenter)
                        .fillMaxWidth()
                        .navigationBarsPadding()
                        .padding(horizontal = BottomBarMetrics.side)
                        .padding(bottom = BottomBarMetrics.bottom),
                )
            }
        },
    )
}
