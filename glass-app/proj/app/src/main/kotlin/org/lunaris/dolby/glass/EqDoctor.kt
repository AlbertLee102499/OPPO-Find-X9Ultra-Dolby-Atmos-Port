package org.lunaris.dolby.glass

import android.content.Context
import android.content.pm.ApplicationInfo
import android.media.audiofx.AudioEffect
import java.util.UUID
import kotlin.math.abs
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.BandGain
import org.lunaris.dolby.domain.models.EqualizerPreset
import org.lunaris.dolby.domain.models.EqualizerUiState

/**
 * 均衡器选了没反应时，查清是哪一步不通。原 App 写不进杜比时只记一行调试日志，界面上什么都不说，看起来就是“点了没用”。
 */
object EqDoctor {
    private val DAP: UUID = UUID.fromString("9d4921da-8225-4f29-aefa-39537a04bcaa")

    /** 只在测试里用：直接给出原因 */
    var fake: Int? = null

    /** 不用试就知道写不进去的两种情况；没查出来返回 null */
    fun blocked(context: Context): Int? {
        fake?.let { return it }
        // 杜比的参数要用系统的隐藏接口写，只有系统应用能用。模块没加载时，App 就只是个普通应用
        val flags = context.applicationInfo.flags
        if (flags and (ApplicationInfo.FLAG_SYSTEM or ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) == 0) return R.string.eq_fail_not_system
        val list = runCatching { AudioEffect.queryEffects() }.getOrNull()
        if (!list.isNullOrEmpty() && list.none { it.uuid == DAP || it.type == DAP }) return R.string.eq_fail_no_dolby
        return null
    }

    /** 选中的预设已经生效：杜比读回来的增益和它一样（原 App 的核对也允许差 0.1 dB）。段数不同的要换算，只比名字 */
    fun applied(ui: EqualizerUiState.Success, preset: EqualizerPreset): Boolean =
        if (preset.bandMode == ui.bandMode) same(preset.bandGains, ui.bandGains) else ui.currentPreset.name == preset.name

    /** 点了以后增益一点没变，才算没写进去。变成了别的样子，是用户接着又拖了曲线、换了场景，不能再写一遍盖掉 */
    fun ignored(ui: EqualizerUiState.Success, preset: EqualizerPreset, before: List<BandGain>) = !applied(ui, preset) && same(before, ui.bandGains)

    private fun same(a: List<BandGain>, b: List<BandGain>) = a.size == b.size && a.indices.all { abs(a[it].gain - b[it].gain) <= 1 }
}
