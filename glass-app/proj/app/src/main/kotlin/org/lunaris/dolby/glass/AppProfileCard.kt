package org.lunaris.dolby.glass

import android.app.AppOpsManager
import android.content.Context
import android.content.Intent
import android.os.Process
import android.widget.Toast
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.width
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.lifecycle.repeatOnLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import androidx.compose.material3.Text
import org.lunaris.dolby.R
import org.lunaris.dolby.fix.AppProfileSource
import org.lunaris.dolby.service.AppProfileMonitorService

/**
 * “按应用设置音效场景”：原 App 的卡片是 Material 风格，这里按玻璃分组列表重做一遍。
 * 读写的偏好、启停监听服务、权限检查、和“按设备记忆音效”的互斥，都和原卡片一致：
 *  - 打开自动切换：没有“使用情况访问”权限先弹框去授权；按设备记忆开着时不让开
 *  - 打开按设备记忆：如果自动切换开着，先把它关掉并提示
 *  - 默认音效：AppProfileSource.setDefault（没有前台应用规则时回到这个场景）
 */
@Composable
fun AppProfileGlassCard(onManage: () -> Unit) {
    val context = LocalContext.current
    val prefs = remember { context.getSharedPreferences("dolby_prefs", Context.MODE_PRIVATE) }
    var monitoring by remember { mutableStateOf(prefs.getBoolean("app_profile_monitoring_enabled", false)) }
    var deviceMemory by remember { mutableStateOf(prefs.getBoolean("device_state_memory_enabled", false)) }
    var showToasts by remember { mutableStateOf(prefs.getBoolean("app_profile_show_toasts", true)) }
    var headphoneOnly by remember { mutableStateOf(prefs.getBoolean("app_profile_headphone_only", false)) }
    var defaultProfile by remember { mutableIntStateOf(runCatching { AppProfileSource.defaultProfile(context) }.getOrDefault(0)) }
    var pickDefault by remember { mutableStateOf(false) }
    var askPermission by remember { mutableStateOf(false) }

    fun setMonitoring(on: Boolean) {
        if (on && !hasUsageStatsPermission(context)) { askPermission = true; return }
        if (on && deviceMemory) return
        monitoring = on
        prefs.edit().putBoolean("app_profile_monitoring_enabled", on).apply()
        if (on) AppProfileMonitorService.Companion.startMonitoring(context)
        else AppProfileMonitorService.Companion.stopMonitoring(context)
    }

    fun setDeviceMemory(on: Boolean) {
        if (on && monitoring) {
            monitoring = false
            prefs.edit().putBoolean("app_profile_monitoring_enabled", false).apply()
            AppProfileMonitorService.Companion.stopMonitoring(context)
            Toast.makeText(context, context.getString(R.string.app_profile_conflict_toast), Toast.LENGTH_SHORT).show()
        }
        deviceMemory = on
        prefs.edit().putBoolean("device_state_memory_enabled", on).apply()
    }

    val profileNames = Profiles.associate { it.id to stringResource(it.name) }

    GlassGroup {
        SwitchRow(
            stringResource(R.string.app_profiles_auto_switch),
            if (deviceMemory) stringResource(R.string.app_profile_conflict_summary) else null,
            "square.grid.3x3.fill", TileColors.apps, monitoring, { setMonitoring(it) },
            first = true, enabled = !deviceMemory || monitoring,
        )
        Reveal(monitoring) {
            SwitchRow(
                stringResource(R.string.app_profiles_headphone_only), stringResource(R.string.app_profiles_headphone_only_description),
                "headphones", TileColors.surround, headphoneOnly,
                { headphoneOnly = it; prefs.edit().putBoolean("app_profile_headphone_only", it).apply() },
            )
            SwitchRow(
                stringResource(R.string.app_profiles_show_toasts), null,
                "bell.fill", TileColors.treble, showToasts,
                { showToasts = it; prefs.edit().putBoolean("app_profile_show_toasts", it).apply() },
            )
            GlasmioListRow(
                title = stringResource(R.string.default_scene),
                leading = { IconTile("clock.arrow.circlepath", TileColors.leveler) },
                trailing = {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(profileNames[defaultProfile] ?: "", style = IosTypography.body, color = GlasmioTheme.colors.secondaryContent)
                        Spacer(Modifier.width(6.dp))
                        SfIcon("chevron.up.chevron.down", null, tint = GlasmioTheme.colors.secondaryContent, size = 14.dp)
                    }
                },
                onClick = { pickDefault = !pickDefault },
            )
            Reveal(pickDefault) {
                for (p in Profiles) {
                    GlasmioListRow(
                        title = profileNames[p.id] ?: "",
                        leading = { Spacer(Modifier.width(30.dp)) },
                        trailing = {
                            if (p.id == defaultProfile) SfIcon("checkmark", null, tint = TileColors.accent, size = 16.dp)
                        },
                        onClick = {
                            runCatching { AppProfileSource.setDefault(context, p.id) }
                            defaultProfile = p.id
                            pickDefault = false
                        },
                    )
                }
            }
        }
        SwitchRow(
            stringResource(R.string.device_state_memory_title),
            if (monitoring) stringResource(R.string.device_state_memory_conflict_summary) else stringResource(R.string.device_state_memory_summary),
            "rectangle.connected.to.line.below", TileColors.device, deviceMemory, { setDeviceMemory(it) },
            enabled = !monitoring,
        )
        GlasmioListRow(
            title = stringResource(R.string.app_profiles_manage),
            leading = { IconTile("list.bullet", TileColors.accent) },
            onClick = onManage,
        )
    }

    GlasmioAlertDialog(
        visible = askPermission,
        onDismissRequest = { askPermission = false },
        title = stringResource(R.string.app_profiles_permission_required),
        message = stringResource(R.string.app_profiles_permission_required_details),
        buttons = listOf(
            GlasmioAlertButtonSpec(stringResource(R.string.cancel), { askPermission = false }, role = GlasmioAlertButtonRole.Cancel),
            GlasmioAlertButtonSpec(stringResource(R.string.go_settings), {
                askPermission = false
                runCatching {
                    context.startActivity(Intent("android.settings.USAGE_ACCESS_SETTINGS").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                }
            }),
        ),
    )
}

/** 还没给通知使用权时提醒一行，点开说明用途再去设置；给了就不显示。回到 App 时重新看一次 */
@Composable
fun NotificationAccessRow() {
    val context = LocalContext.current
    val lifecycle = androidx.lifecycle.compose.LocalLifecycleOwner.current.lifecycle
    var granted by remember { mutableStateOf(hasNotificationAccess(context)) }
    var explain by remember { mutableStateOf(false) }
    androidx.compose.runtime.LaunchedEffect(lifecycle) {
        lifecycle.repeatOnLifecycle(androidx.lifecycle.Lifecycle.State.RESUMED) { granted = hasNotificationAccess(context) }
    }
    if (granted) return
    GlassGroup {
        GlasmioListRow(
            title = stringResource(R.string.notification_access_required),
            subtitle = stringResource(R.string.notification_access_required_desc),
            leading = { IconTile("bell.badge.fill", TileColors.treble) },
            onClick = { explain = true },
            showTopSeparator = false,
        )
    }
    GlasmioAlertDialog(
        visible = explain,
        onDismissRequest = { explain = false },
        title = stringResource(R.string.enable_notification_access),
        message = stringResource(R.string.notification_access_permission_details),
        buttons = listOf(
            GlasmioAlertButtonSpec(stringResource(R.string.cancel), { explain = false }, role = GlasmioAlertButtonRole.Cancel),
            GlasmioAlertButtonSpec(stringResource(R.string.go_settings), {
                explain = false
                runCatching {
                    context.startActivity(Intent("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                }
            }),
        ),
    )
}

private fun hasNotificationAccess(context: Context): Boolean = runCatching {
    val me = android.content.ComponentName(context, org.lunaris.dolby.service.DolbyNotificationListener::class.java).flattenToString()
    android.provider.Settings.Secure.getString(context.contentResolver, "enabled_notification_listeners")?.contains(me) == true
}.getOrDefault(false)

private fun hasUsageStatsPermission(context: Context): Boolean {
    val ops = context.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
    @Suppress("DEPRECATION")
    val mode = ops.checkOpNoThrow("android:get_usage_stats", Process.myUid(), context.packageName)
    return mode == AppOpsManager.MODE_ALLOWED
}
