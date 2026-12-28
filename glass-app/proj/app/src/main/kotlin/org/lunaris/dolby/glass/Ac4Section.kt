package org.lunaris.dolby.glass

import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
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

/**
 * 原模块 1.3.2 起“高级”页的 AC4 IMS 卡片（Ac4SettingsRow）的玻璃版：
 * 没有对象的 AC4（IMS）要不要交给空间音频、以及 4 档调音。都经模块的 audioinfo 后台小程序即时 setprop 并写回 config.conf。
 */
private object Ac4Cfg {
    /** [ims, tune, mc]；后台小程序没响应返回 null。 */
    fun read(): IntArray? = try { AudioDump.parseAc4Cfg(InfoClient.ask("ac4cfg").text) } catch (_: Throwable) { null }
    /** 上次读到的，再进页面先照它显示 */
    var last: IntArray? = null
    fun send(cmd: String): Boolean = try { InfoClient.ask(cmd).text?.trim() == "ok" } catch (_: Throwable) { false }
}

@Composable
fun Ac4Section() {
    var cfg by remember { mutableStateOf(Ac4Cfg.last) }
    var loaded by remember { mutableStateOf(false) }
    var failed by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    LaunchedEffect(Unit) {
        cfg = withContext(Dispatchers.IO) { Ac4Cfg.read() }.also { Ac4Cfg.last = it }
        loaded = true
    }
    fun send(cmd: String, update: (IntArray) -> Unit) {
        cfg?.let { val c = it.copyOf(); update(c); cfg = c; Ac4Cfg.last = c }
        scope.launch { failed = !withContext(Dispatchers.IO) { Ac4Cfg.send(cmd) } }
    }

    val c = cfg
    val avail = c != null
    val ims = c?.get(0) == 1
    val tune = c?.get(1) ?: 2
    val tuneNames = listOf(
        R.string.ac4_tune_off, R.string.ac4_tune_clear, R.string.ac4_tune_dolby, R.string.ac4_tune_rich,
    ).map { stringResource(it) }
    val tuneDesc = stringResource(
        when (tune) {
            1 -> R.string.ac4_tune_clear_desc
            2 -> R.string.ac4_tune_dolby_desc
            3 -> R.string.ac4_tune_rich_desc
            else -> R.string.ac4_tune_off_desc
        },
    )

    SectionBlock {
        SectionHeader(stringResource(R.string.ac4_section))
        GlassGroup {
            SwitchRow(
                stringResource(R.string.ac4_ims_title),
                stringResource(if (ims) R.string.ac4_ims_on else R.string.ac4_ims_off),
                "headphones", TileColors.surround, ims,
                { on -> send(if (on) "set_ac4ims 1" else "set_ac4ims 0") { it[0] = if (on) 1 else 0 } },
                first = true, enabled = avail,
            )
            GlasmioListRow(
                title = stringResource(R.string.ac4_tune_title),
                subtitle = tuneDesc,
                leading = { IconTile("slider.horizontal.3", TileColors.bass) },
                enabled = avail,
            )
            PickSegmented(
                items = tuneNames.mapIndexed { i, n -> i to n },
                value = tune,
                onPick = { t -> send("set_ac4tune $t") { it[1] = t } },
                enabled = avail,
                modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 14.dp),
            )
        }
        val foot = when {
            loaded && !avail -> stringResource(R.string.ac4_unavailable)
            failed -> stringResource(R.string.ac4_send_failed)
            c != null && c[2] == 0 -> stringResource(R.string.ac4_mc_off)
            else -> stringResource(R.string.ac4_footer)
        }
        Footer(foot)
    }
}
