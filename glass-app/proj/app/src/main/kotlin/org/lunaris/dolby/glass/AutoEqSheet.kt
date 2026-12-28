package org.lunaris.dolby.glass

import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import org.lunaris.dolby.R
import org.lunaris.dolby.data.autoeq.IndexEntry
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel

/**
 * 均衡器页上的 AutoEQ 卡片：一行，显示当前已应用的配置，点开弹出 [AutoEqSheet]。
 * [names] 是完整列表里 id → 名字（搜索框为空时 ViewModel 给的就是完整列表），用来显示已应用配置的名字。
 */
@Composable
fun AutoEqCard(appliedId: String?, appliedName: String?, onOpen: () -> Unit) {
    GlassGroup {
        GlasmioListRow(
            title = stringResource(R.string.dolby_autoeq_title),
            subtitle = if (!appliedId.isNullOrEmpty()) {
                stringResource(R.string.glass_autoeq_applied_hint, appliedName ?: appliedId)
            } else {
                stringResource(R.string.glass_autoeq_row_hint)
            },
            leading = { IconTile("headphones", TileColors.surround) },
            onClick = onOpen,
            showTopSeparator = false,
        )
    }
}

/**
 * 和原版 App 的 AutoEqSelectionDialog 一样：上面搜索，下面列出配置（不搜索时是全部 8000 多个），点一个就应用。
 * 列表是懒加载的，八千多行也只画屏幕上那些。
 */
@Composable
fun AutoEqSheet(
    vm: EqualizerViewModel,
    visible: Boolean,
    appliedId: String?,
    onApplied: (IndexEntry) -> Unit,
    onDismiss: () -> Unit,
) {
    val context = LocalContext.current
    val query by vm.searchQuery.collectAsStateWithLifecycle()
    val results by vm.filteredAutoEqList.collectAsStateWithLifecycle()
    @Suppress("UNCHECKED_CAST")
    val loading by (vm.isSearchLoading as kotlinx.coroutines.flow.StateFlow<Boolean>).collectAsStateWithLifecycle()
    val listState = rememberLazyListState()
    LaunchedEffect(query) { listState.scrollToItem(0) }

    GlassSheet(title = stringResource(R.string.dolby_autoeq_title), visible = visible, onDismiss = onDismiss) {
        // 输入的字先留在这里再交给 ViewModel：直接用它回传的值，中文输入法拼到一半会乱跳
        var typed by remember(visible) { mutableStateOf("") }
        SearchField(
            typed, { typed = it; vm.updateSearchQuery(it) }, stringResource(R.string.dolby_autoeq_search_hint),
            Modifier.padding(horizontal = 16.dp).padding(top = 6.dp),
        )
        SheetCount(
            when {
                loading && results.isEmpty() -> stringResource(R.string.glass_autoeq_loading)
                results.isEmpty() -> stringResource(R.string.glass_autoeq_none)
                else -> stringResource(R.string.glass_autoeq_count, results.size)
            },
        )
        LazyColumn(Modifier.fillMaxWidth().weight(1f), state = listState) {
            itemsIndexed(results, key = { _, e -> e.id }) { i, entry ->
                val on = entry.id == appliedId
                GlasmioListRow(
                    title = entry.name,
                    subtitle = listOfNotNull(entry.source, entry.measurementRig)
                        .filter { it.isNotBlank() }.distinct().joinToString(" · "),
                    onClick = {
                        vm.applyAutoEqProfileNetwork(context, entry)
                        onApplied(entry)
                    },
                    showDisclosure = false,
                    showTopSeparator = i > 0,
                    trailing = if (on) {
                        { SfIcon("checkmark", null, tint = GlasmioTheme.colors.accent, size = 18.dp) }
                    } else null,
                    modifier = Modifier.semantics { selected = on; role = Role.RadioButton },
                )
            }
        }
    }
}

/** 搜索框下面那行小字：找到了多少个 */
@Composable
fun SheetCount(text: String) {
    Text(
        text,
        style = IosTypography.footnote,
        color = GlasmioTheme.colors.secondaryContent,
        modifier = Modifier.fillMaxWidth().padding(start = 20.dp, end = 20.dp, top = 10.dp, bottom = 4.dp),
    )
}

/** 记住完整列表里各配置的名字（搜索框为空时 ViewModel 给的是完整列表），已应用的配置在搜索后也能显示名字。 */
@Composable
fun rememberAutoEqNames(vm: EqualizerViewModel): Map<String, String> {
    val query by vm.searchQuery.collectAsStateWithLifecycle()
    val results by vm.filteredAutoEqList.collectAsStateWithLifecycle()
    var names by remember { mutableStateOf<Map<String, String>>(emptyMap()) }
    LaunchedEffect(query, results) {
        if (query.isBlank() && results.size > names.size) names = results.associate { it.id to it.name }
    }
    return names
}
