package org.lunaris.dolby.ui;

import androidx.compose.runtime.Composer;
import androidx.compose.ui.Modifier;
import androidx.navigation.NavController;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import org.lunaris.dolby.headtrack.HeadTrackNav;
import org.lunaris.dolby.ui.components.AppProfileSettingsComponentKt;
import org.lunaris.dolby.ui.components.NotificationListenerPermissionCardKt;
import org.lunaris.dolby.ui.screens.AppProfileScreenKt;
import org.lunaris.dolby.ui.screens.ModernAdvancedSettingsScreenKt;
import org.lunaris.dolby.ui.screens.PresetImportExportScreenKt;
import org.lunaris.dolby.ui.theme.ThemeKt;
import org.lunaris.dolby.ui.viewmodel.AppProfileViewModel;
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel;
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel;

/**
 * 调用原 App 里保留下来的页面和组件。
 * 原 App 打包后 @Composable 注解已经丢了，Kotlin 看不出它们要 Composer 参数，
 * 所以经 Java 按实际的 JVM 签名调用：最后两个参数是当前 Composer 和 changed 标记（0 = 不确定，总是重组）。
 */
public final class OldUi {
    private OldUi() {}

    /** 原主题：深色、动态取色、内容。content 是 Kotlin 的 @Composable () -> Unit，运行时就是 Function2。 */
    @SuppressWarnings("unchecked")
    public static void theme(boolean dark, Object content, Composer composer) {
        ThemeKt.DolbyTheme(dark, true, (Function2<? super Composer, ? super Integer, Unit>) content, composer, 0, 0);
    }

    /** 原版界面的整套导航（首页/均衡器/高级/追踪…），和原 DolbyActivity 里放的一样。 */
    public static void navHost(DolbyViewModel vm, EqualizerViewModel eq, Composer composer) {
        org.lunaris.dolby.ui.screens.NavigationKt.DolbyNavHost(vm, eq, composer, 0);
    }

    /** package.py 插进原版首页顶栏的按钮：打开界面风格/深浅色设置。 */
    public static void styleAction(Composer composer) {
        org.lunaris.dolby.glass.UiStyleKt.OriginalStyleAction(composer, 0);
    }

    /** package.py 把原底栏那一句换成这里：原导航条 + 切回 iOS 风格的圆按钮，同一行居中。 */
    @SuppressWarnings("unchecked")
    public static void navBar(String route, Function1<? super String, Unit> onSelect, Composer composer) {
        org.lunaris.dolby.glass.UiStyleKt.OriginalNavBar(route, (Function1<String, Unit>) onSelect, composer, 0);
    }

    /** 原 App 的悬浮导航条（modifier 用它自己的默认值）。 */
    public static void toolbar(String route, Function1<? super String, Unit> onSelect, androidx.compose.ui.Modifier modifier, Composer composer) {
        org.lunaris.dolby.ui.components.FloatingNavToolbarKt.FloatingNavToolbar(route, onSelect, modifier, composer, 0, 0);
    }

    public static void advancedScreen(DolbyViewModel vm, NavController nav, Composer composer) {
        ModernAdvancedSettingsScreenKt.ModernAdvancedSettingsScreen(vm, nav, composer, 0);
    }

    public static void appProfileScreen(AppProfileViewModel vm, NavController nav, Composer composer) {
        AppProfileScreenKt.AppProfileScreen(vm, nav, composer, 0);
    }

    public static void importExportScreen(EqualizerViewModel vm, NavController nav, Composer composer) {
        PresetImportExportScreenKt.PresetImportExportScreen(vm, nav, composer, 0);
    }

    /** “按应用设置音效场景”卡片（含按设备记忆、默认场景那一行）。 */
    public static void appProfileCard(Function0<Unit> onManage, Modifier modifier, Composer composer) {
        AppProfileSettingsComponentKt.AppProfileSettingsCard(onManage, modifier, composer, 0, 0);
    }

    /** 通知使用权提示卡片（已授权时它自己不显示）。 */
    public static void notificationListenerCard(Modifier modifier, Composer composer) {
        NotificationListenerPermissionCardKt.NotificationListenerPermissionCard(modifier, composer, 0, 0);
    }

    /** 头部追踪页：是否显示（系统开了头部追踪，或设置了总是显示）。 */
    public static boolean headTrackVisible() {
        return HeadTrackNav.pageCount() == 4;
    }

    /** 告诉头部追踪页当前是否在它这一页（不在时它会停掉动画和传感器）。 */
    public static void headTrackSelected(boolean selected, Composer composer) {
        HeadTrackNav.routeForPage(selected ? 3 : 0, composer);
    }

    public static void headTrackPage(Composer composer) {
        HeadTrackNav.pageContent(composer);
    }
}
