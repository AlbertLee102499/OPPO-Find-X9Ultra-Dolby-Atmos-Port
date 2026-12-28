package org.lunaris.dolby.glass

import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp
import androidx.core.graphics.drawable.toBitmap
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioIconButton
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import org.lunaris.dolby.R
import org.lunaris.dolby.data.AppInfo
import org.lunaris.dolby.domain.models.AppProfileUiState
import org.lunaris.dolby.ui.viewmodel.AppProfileViewModel

/** 没有单独指定场景（AppProfileManager.getAppProfile 的默认值） */
private const val UNASSIGNED = -1

/**
 * “每个应用的场景”：原 App 的 AppProfileScreen 是 Material 风格，这里换成和其他页一样的样式。
 * 数据和写入都还是原来的 ViewModel。已经指定过的排在最前面单独一组；点一行弹出场景来选。
 */
@Composable
fun AppProfilesPage(vm: AppProfileViewModel, onBack: () -> Unit) {
    val state by vm.uiState.collectAsStateWithLifecycle()
    var query by remember { mutableStateOf("") }
    var picking by remember { mutableStateOf<AppInfo?>(null) }
    var confirmClear by remember { mutableStateOf(false) }
    val names = Profiles.associate { it.id to stringResource(it.name) }
    val haptic = rememberHaptics()
    val ok = state as? AppProfileUiState.Success
    val assigned = ok?.apps.orEmpty().filter { it.assignedProfile != UNASSIGNED }

    SubPage(
        title = stringResource(R.string.app_scenes_title),
        onBack = onBack,
        actions = {
            if (assigned.isNotEmpty()) GlasmioIconButton(onClick = { confirmClear = true }) {
                SfIcon("trash", stringResource(R.string.app_profiles_clear_all), size = 20.dp)
            }
        },
        overlay = {
            val app = rememberLast(picking)
            GlassSheet(title = app?.appName.orEmpty(), visible = picking != null, onDismiss = { picking = null }, short = true) {
                val now = app?.assignedProfile ?: UNASSIGNED
                @Composable fun choice(id: Int, name: String, symbol: String, first: Boolean) = GlasmioListRow(
                    title = name,
                    leading = { IconTile(symbol, if (id == UNASSIGNED) TileColors.leveler else sceneColor(id).tile) },
                    trailing = if (id == now) { { SfIcon("checkmark", null, tint = GlasmioTheme.colors.accent, size = 18.dp) } } else null,
                    onClick = {
                        haptic.tick()
                        app?.packageName?.let { if (id == UNASSIGNED) vm.removeAppProfile(it) else vm.setAppProfile(it, id) }
                        picking = null
                    },
                    showDisclosure = false, showTopSeparator = !first,
                    modifier = Modifier.semantics { selected = id == now; role = Role.RadioButton },
                )
                choice(UNASSIGNED, stringResource(R.string.app_scenes_follow_default), "clock.arrow.circlepath", true)
                for (p in Profiles) choice(p.id, names[p.id].orEmpty(), p.symbol, false)
            }

            GlasmioAlertDialog(
                visible = confirmClear,
                onDismissRequest = { confirmClear = false },
                title = stringResource(R.string.app_profiles_clear_all),
                message = stringResource(R.string.app_profiles_clear_all_message),
                buttons = listOf(
                    GlasmioAlertButtonSpec(stringResource(R.string.cancel), { confirmClear = false }, role = GlasmioAlertButtonRole.Cancel),
                    GlasmioAlertButtonSpec(stringResource(R.string.clear), { confirmClear = false; vm.clearAllAppProfiles() }, role = GlasmioAlertButtonRole.Destructive),
                ),
            )
        },
    ) {
        if (ok == null) {
            val error = state as? AppProfileUiState.Error
            if (error == null) item { LoadingText(stringResource(R.string.app_profiles_loading)) }
            else {
                item { LoadingText(error.message) }
                item { GlassGroup { ActionRow(stringResource(R.string.app_profiles_retry), "arrow.clockwise", { vm.loadApps() }, first = true) } }
            }
            return@SubPage
        }
        item(key = "search") {
            SearchField(query, { query = it }, stringResource(R.string.app_profiles_search_hint))
        }
        val q = query.trim().lowercase()
        fun match(a: AppInfo) = q.isEmpty() || a.appName.lowercase().contains(q) || a.packageName.lowercase().contains(q)
        val mine = assigned.filter(::match)
        val rest = ok.apps.filter { it.assignedProfile == UNASSIGNED && match(it) }
        if (mine.isNotEmpty()) {
            item(key = "mine") { SectionHeader(stringResource(R.string.app_scenes_assigned)) }
            item(key = "mineList") {
                GlassGroup { mine.forEachIndexed { i, a -> AppSceneRow(a, names[a.assignedProfile], i == 0) { picking = a } } }
            }
        }
        if (rest.isNotEmpty()) {
            item(key = "rest") { SectionHeader(stringResource(R.string.app_scenes_rest)) }
            // 应用可能有上百个：分成一小段一小段，只画看得见的
            val parts = rest.chunked(12)
            items(parts.size, key = { "rest$it" }) { k ->
                GlassGroup { parts[k].forEachIndexed { i, a -> AppSceneRow(a, null, i == 0) { picking = a } } }
            }
        }
        if (mine.isEmpty() && rest.isEmpty()) item { LoadingText(stringResource(R.string.app_profiles_no_apps_found)) }
    }
}

@Composable
private fun AppSceneRow(a: AppInfo, scene: String?, first: Boolean, onClick: () -> Unit) {
    val icon = remember(a.packageName) { runCatching { a.icon?.toBitmap(96, 96)?.asImageBitmap() }.getOrNull() }
    GlasmioListRow(
        title = a.appName,
        leading = {
            if (icon != null) Image(icon, null, Modifier.size(30.dp).clip(RoundedCornerShape(7.dp)))
            else IconTile("app.fill", TileColors.leveler)
        },
        trailing = {
            Row(verticalAlignment = Alignment.CenterVertically) {
                if (scene != null) {
                    Text(scene, style = IosTypography.body, color = GlasmioTheme.colors.secondaryContent)
                    Spacer(Modifier.width(6.dp))
                }
                SfIcon("chevron.up.chevron.down", null, tint = GlasmioTheme.colors.tertiaryContent, size = 14.dp)
            }
        },
        onClick = onClick,
        showTopSeparator = !first,
    )
}
