package org.lunaris.dolby.glass

import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R
import org.lunaris.dolby.info.AudioDump
import org.lunaris.dolby.info.InfoClient

/** 上次读到的，再进页面先照它显示 */
private var lastHrir: IntArray? = null

/**
 * 原模块 1.4.0 “高级”页的“空间音频头部模型”卡片（HrirRow）的玻璃版：
 * 原厂 / KU100 / KEMAR / FABIAN 四档，经 audioinfo 后台小程序调模块的 hrir.sh，成功才写回 config.conf。
 */
@Composable
fun HrirSection() {
    var cfg by remember { mutableStateOf(lastHrir) }           // [设置的档, 生效的档]
    var loaded by remember { mutableStateOf(false) }
    var err by remember { mutableIntStateOf(0) }               // 0 无，1 没响应，2 没切成功
    var changed by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    suspend fun read() = withContext(Dispatchers.IO) {
        try { AudioDump.parseHrirCfg(InfoClient.ask("hrircfg").text) } catch (_: Throwable) { null }
    }
    LaunchedEffect(Unit) { cfg = read().also { lastHrir = it }; loaded = true }

    val c = cfg
    val want = c?.get(0) ?: 0
    val now = c?.get(1) ?: 0
    val names = listOf(R.string.hrir_stock, R.string.hrir_ku100, R.string.hrir_kemar, R.string.hrir_fabian)
        .map { stringResource(it) }
    val desc = stringResource(
        when (want) {
            1 -> R.string.hrir_ku100_desc
            2 -> R.string.hrir_kemar_desc
            3 -> R.string.hrir_fabian_desc
            else -> R.string.hrir_stock_desc
        },
    )
    val note = when {
        loaded && c == null -> stringResource(R.string.hrir_no_helper)
        err == 1 -> stringResource(R.string.hrir_no_helper)
        err == 2 -> stringResource(R.string.hrir_failed)
        now != want -> stringResource(R.string.hrir_not_applied)
        changed -> stringResource(R.string.hrir_changed)
        else -> stringResource(R.string.hrir_footer)
    }

    SectionBlock {
        SectionHeader(stringResource(R.string.hrir_section))
        GlassGroup {
            GlasmioListRow(
                title = stringResource(R.string.hrir_title),
                subtitle = desc,
                leading = { IconTile("person.wave.2.fill", TileColors.dialogue) },
                enabled = c != null,
            )
            PickSegmented(
                items = names.mapIndexed { i, n -> i to n },
                value = want,
                onPick = { v ->
                    cfg = intArrayOf(v, now)
                    scope.launch {
                        val ans = withContext(Dispatchers.IO) {
                            try { InfoClient.ask("set_hrir $v").text?.trim() } catch (_: Throwable) { null }
                        }
                        err = when (ans) { null -> 1; "ok" -> 0; else -> 2 }
                        changed = ans == "ok"
                        cfg = (read() ?: cfg).also { lastHrir = it }
                    }
                },
                enabled = c != null,
                modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 14.dp),
            )
        }
        Footer(note)
    }
}
