package org.lunaris.dolby.glass

import android.content.Context
import android.widget.Toast
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R
import org.lunaris.dolby.fix.SoundField
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel

private val Widths = listOf(R.string.field_standard, R.string.field_wide, R.string.field_wider, R.string.field_widest)
private val HeadphoneWidths = listOf(R.string.dolby_off, R.string.field_wide, R.string.field_wider, R.string.field_widest)
// 从干净到混响多；数字是 SoundField.STYLE 的值
private val HeadphoneStyles = listOf(1 to R.string.style_clear, 0 to R.string.style_standard, 2 to R.string.style_room)
private val BassStrengths = listOf(R.string.vbass_standard, R.string.vbass_strong, R.string.vbass_stronger, R.string.vbass_max)

/** 这个场景里声场扩展和虚拟低音的设置（SoundField.java）。原 App 的设置状态里没有这几项，直接读写场景设置文件。 */
class SoundFieldState(val profile: Int, private val context: Context, private val write: (String, Any) -> Unit) {
    private var version by mutableIntStateOf(0)
    private val prefs get() = context.getSharedPreferences("profile_$profile", Context.MODE_PRIVATE)
    val bass: Boolean get() { version; return SoundField.bassOn(prefs, profile) }
    val crosstalk: Boolean get() { version; return prefs.getBoolean(SoundField.CROSSTALK, false) }
    fun level(key: String): Int { version; return SoundField.level(prefs, key) }
    fun refresh() { version++ }
    fun set(key: String, value: Any) = write(key, value)
}

/** [refreshKey] 变了就重新读：低音增强会带着没单独设过的虚拟低音一起变，重置场景会清掉设置。 */
@Composable
fun rememberSoundField(vm: DolbyViewModel, profile: Int, refreshKey: Any?): SoundFieldState {
    val context = LocalContext.current.applicationContext
    val scope = rememberCoroutineScope()
    return remember(vm, profile, refreshKey) {
        var state: SoundFieldState? = null
        SoundFieldState(profile, context) { key, value ->
            scope.launch {
                val ok = withContext(Dispatchers.IO) {
                    SoundField.set(vm, context.getSharedPreferences("profile_$profile", Context.MODE_PRIVATE), profile, key, value)
                }
                state?.refresh()
                if (!ok) Toast.makeText(context, R.string.field_failed, Toast.LENGTH_SHORT).show()
            }
        }.also { state = it }
    }
}

@Composable
private fun Steps(state: SoundFieldState, key: String, names: List<Int>, enabled: Boolean) {
    PickSegmented(
        items = names.mapIndexed { i, n -> i to stringResource(n) },
        value = state.level(key),
        onPick = { state.set(key, it) },
        enabled = enabled,
        resetKey = state.profile,
        modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp),
    )
}

/** 虚拟低音：杜比只给手机扬声器做，耳机上不显示 */
@Composable
fun ColumnScope.VirtualBassRows(state: SoundFieldState, enabled: Boolean) {
    SwitchRow(
        stringResource(R.string.vbass_title), stringResource(R.string.vbass_summary),
        "waveform.badge.plus", TileColors.bass, state.bass, { state.set(SoundField.BASS, it) }, enabled = enabled, resetKey = state.profile,
    )
    Reveal(state.bass) { Steps(state, SoundField.BASS_LEVEL, BassStrengths, enabled) }
}

/** 外放：单独的一项；“扬声器虚拟沉浸音频”开着时效果更大 */
@Composable
fun ColumnScope.SpeakerWidthRows(state: SoundFieldState, enabled: Boolean, onCrosstalk: (Boolean) -> Unit) {
    // 横屏环绕自己就在处理左右声道，开着时不用宽度
    SwitchRow(
        stringResource(R.string.crosstalk_title), stringResource(R.string.crosstalk_summary),
        "arrow.left.and.right", TileColors.surround, state.crosstalk, onCrosstalk, enabled = enabled, resetKey = state.profile,
    )
    Reveal(!state.crosstalk) { SpeakerWidth(state, enabled) }
}

@Composable
private fun ColumnScope.SpeakerWidth(state: SoundFieldState, enabled: Boolean) {
    GlasmioListRow(
        title = stringResource(R.string.field_title),
        subtitle = stringResource(R.string.field_speaker_summary),
        leading = { IconTile("arrow.left.and.right", TileColors.surround) },
        enabled = enabled,
    )
    Steps(state, SoundField.SPEAKER, Widths, enabled)
}

/** 耳机空间风格：改的是虚拟沉浸音频的房间，关着时不显示。[spatial] 手机的空间音频在渲染声场，这一项不起作用 */
@Composable
fun ColumnScope.HeadphoneStyleRows(state: SoundFieldState, enabled: Boolean, spatial: Boolean) {
    GlasmioListRow(
        title = stringResource(R.string.style_title),
        subtitle = stringResource(if (spatial) R.string.field_spatial_on else R.string.style_summary),
        leading = { IconTile("airpods.gen3", TileColors.surround) },
        enabled = enabled,
    )
    PickSegmented(
        items = HeadphoneStyles.map { (v, n) -> v to stringResource(n) },
        value = state.level(SoundField.STYLE),
        onPick = { state.set(SoundField.STYLE, it) },
        enabled = enabled,
        resetKey = state.profile,
        modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp),
    )
}

/** 耳机：单独的一项，不需要开虚拟沉浸音频。[spatial] 同上 */
@Composable
fun HeadphoneWidthRows(state: SoundFieldState, enabled: Boolean, spatial: Boolean) {
    GlasmioListRow(
        title = stringResource(R.string.field_title),
        subtitle = stringResource(if (spatial) R.string.field_spatial_on else R.string.field_headphone_summary),
        leading = { IconTile("arrow.left.and.right", TileColors.surround) },
        enabled = enabled,
    )
    Steps(state, SoundField.HEADPHONE, HeadphoneWidths, enabled)
}
