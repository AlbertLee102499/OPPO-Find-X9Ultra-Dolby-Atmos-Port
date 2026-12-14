package org.lunaris.dolby.glass

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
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
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.statusBars
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioBottomSheet
import io.github.neoruaa.glasmio.ui.GlasmioGroupedList
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioTextField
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
            trailing = { SfIcon("chevron.right", null, tint = GlasmioTheme.colors.secondaryContent, size = 16.dp) },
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
    // 列表铺满到面板底部：窗口高度 − 状态栏 − 导航栏 − 面板把手、搜索框和数量那一行
    val density = androidx.compose.ui.platform.LocalDensity.current
    val winH = with(density) { androidx.compose.ui.platform.LocalWindowInfo.current.containerSize.height.toDp() }
    val sysTop = androidx.compose.foundation.layout.WindowInsets.statusBars.asPaddingValues().calculateTopPadding()
    val sysBottom = androidx.compose.foundation.layout.WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding()
    val listHeight = (winH - sysTop - sysBottom - 132.dp).coerceAtLeast(240.dp)
    val listState = rememberLazyListState()
    LaunchedEffect(query) { listState.scrollToItem(0) }

    GlasmioBottomSheet(
        onDismissRequest = onDismiss,
        visible = visible,
        title = stringResource(R.string.dolby_autoeq_title),
        skipPartiallyExpanded = true,
    ) {
        Column(
            modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            GlasmioTextField(
                value = query,
                onValueChange = { vm.updateSearchQuery(it) },
                placeholder = stringResource(R.string.dolby_autoeq_search_hint),
                modifier = Modifier.fillMaxWidth(),
            )
            Text(
                when {
                    loading && results.isEmpty() -> stringResource(R.string.glass_autoeq_loading)
                    results.isEmpty() -> stringResource(R.string.glass_autoeq_none)
                    else -> stringResource(R.string.glass_autoeq_count, results.size)
                },
                style = IosTypography.footnote,
                color = GlasmioTheme.colors.secondaryContent,
                modifier = Modifier.fillMaxWidth().padding(horizontal = 4.dp),
                textAlign = TextAlign.Start,
            )
            LazyColumn(
                state = listState,
                modifier = Modifier.fillMaxWidth().heightIn(max = listHeight),
            ) {
                itemsIndexed(results, key = { _, e -> e.id }) { i, entry ->
                    GlasmioListRow(
                        title = entry.name,
                        subtitle = listOfNotNull(entry.source, entry.measurementRig)
                            .filter { it.isNotBlank() }.distinct().joinToString(" · "),
                        onClick = {
                            vm.applyAutoEqProfileNetwork(context, entry)
                            onApplied(entry)
                        },
                        showTopSeparator = i > 0,
                        trailing = if (entry.id == appliedId) {
                            { SfIcon("checkmark", null, tint = GlasmioTheme.colors.accent, size = 18.dp) }
                        } else null,
                    )
                }
            }
        }
    }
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
