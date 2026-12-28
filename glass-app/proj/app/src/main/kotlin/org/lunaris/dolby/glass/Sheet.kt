package org.lunaris.dolby.glass

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.segmentedControlBackground
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioBottomSheet
import org.lunaris.dolby.R

/**
 * 从底部弹出的面板：左上角关闭，中间是标题，也能往下划走。
 * 里面的行直接铺到两边，不再套一层卡片：面板自己就是一张卡片。
 *
 * @param short 只有几行的面板：内容多高面板就多高，不铺满整屏；字号调大后放不下时里面能滚动。
 *   不是 short 的面板高度固定，长列表用 `Modifier.weight(1f)` 占满剩下的地方。
 */
@Composable
fun GlassSheet(
    title: String,
    visible: Boolean,
    onDismiss: () -> Unit,
    short: Boolean = false,
    content: @Composable ColumnScope.() -> Unit,
) {
    GlasmioBottomSheet(onDismissRequest = onDismiss, visible = visible, title = title, skipPartiallyExpanded = true, fitContent = short) {
        Column(Modifier.fillMaxWidth()) {
            Box(Modifier.fillMaxWidth().heightIn(min = 52.dp).padding(horizontal = 11.dp), contentAlignment = Alignment.Center) {
                // 面板已经是玻璃了，上面的按钮用纯色，不再叠一层玻璃
                Box(
                    Modifier.align(Alignment.CenterStart).size(44.dp).clip(CapsuleShape).clickable(role = Role.Button, onClick = onDismiss),
                    contentAlignment = Alignment.Center,
                ) {
                    Box(Modifier.size(34.dp).clip(CapsuleShape).background(GlasmioTheme.colors.segmentedControlBackground), contentAlignment = Alignment.Center) {
                        SfIcon("xmark", stringResource(R.string.close), tint = GlasmioTheme.colors.content, size = 13.dp)
                    }
                }
                Text(
                    title,
                    style = IosTypography.headline,
                    color = GlasmioTheme.colors.content,
                    textAlign = TextAlign.Center,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.padding(horizontal = 56.dp).semantics { heading() },
                )
            }
            if (short) Column(Modifier.fillMaxWidth().verticalScroll(rememberScrollState()).padding(top = 4.dp, bottom = 12.dp), content = content)
            else content()
        }
    }
}

/** 值变成 null 之后还给出最后那一个：面板和对话框收回去的一小段时间里，标题和内容不会突然变空 */
@Composable
fun <T : Any> rememberLast(value: T?): T? {
    val last = remember { arrayOfNulls<Any>(1) }
    if (value != null) last[0] = value
    @Suppress("UNCHECKED_CAST")
    return last[0] as T?
}
