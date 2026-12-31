package org.lunaris.dolby.glass

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R
import org.lunaris.dolby.data.PresetExportManager
import org.lunaris.dolby.domain.models.EqualizerPreset
import org.lunaris.dolby.domain.models.EqualizerUiState
import org.lunaris.dolby.ui.OldUi
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel
import kotlin.coroutines.intrinsics.suspendCoroutineUninterceptedOrReturn

/**
 * 原 App 读写预设文件的那一份（文件格式不变，和以前导出的互通）。
 * 它的几个方法返回 kotlin.Result，编译后名字后面带一串字符，Kotlin 里写不出来，所以按名字开头去找。
 */
private class PresetFiles(context: Context) {
    private val m = PresetExportManager(context)
    suspend fun export(p: EqualizerPreset, to: Uri) = call("exportPresetToFile", p, to)
    suspend fun exportAll(p: List<EqualizerPreset>, to: Uri) = call("exportMultiplePresets", p, to)
    suspend fun copy(p: EqualizerPreset) = call("copyPresetToClipboard", p)
    suspend fun share(p: EqualizerPreset) = call("createShareIntent", p) as Intent
    suspend fun paste() = call("importPresetFromClipboard") as EqualizerPreset

    /** 一个文件里可能是一组预设，也可能只有一个 */
    suspend fun import(from: Uri): List<EqualizerPreset> {
        val many = runCatching { (call("importMultiplePresets", from) as List<*>).filterIsInstance<EqualizerPreset>() }.getOrNull()
        return if (!many.isNullOrEmpty()) many else listOf(call("importPresetFromFile", from) as EqualizerPreset)
    }

    /** 失败时抛出原因 */
    private suspend fun call(name: String, vararg args: Any): Any? {
        val f = m.javaClass.methods.first { it.name == name || it.name.startsWith("$name-") || it.name.startsWith("${name}_") }
        val r: Any? = suspendCoroutineUninterceptedOrReturn { c -> f.invoke(m, *args, c) }
        if (r is Result<*>) return r.getOrThrow()
        OldUi.throwIfFailed(r)
        return r
    }
}

/** “导入和导出预设”：原 App 的 PresetImportExportScreen 换成和其他页一样的样式，提示也有了中文。 */
@Composable
fun PresetsPage(vm: EqualizerViewModel, onBack: () -> Unit) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    val files = remember { PresetFiles(context.applicationContext) }
    val state by vm.uiState.collectAsStateWithLifecycle()
    val mine = (state as? EqualizerUiState.Success)?.presets.orEmpty().filter { it.isUserDefined }
    var open by remember { mutableStateOf<EqualizerPreset?>(null) }
    var saving by remember { mutableStateOf<EqualizerPreset?>(null) }
    var deleting by remember { mutableStateOf<EqualizerPreset?>(null) }

    fun toast(text: String) = Toast.makeText(context, text, if (text.length > 24) Toast.LENGTH_LONG else Toast.LENGTH_SHORT).show()
    /** 跑一件事，成功提示 [done]，失败说原因 */
    fun work(done: Int?, job: suspend () -> Unit) {
        scope.launch {
            try {
                job()
                if (done != null) toast(context.getString(done))
            } catch (e: Exception) {
                val why = ((e as? java.lang.reflect.InvocationTargetException)?.targetException ?: e).message
                toast(context.getString(R.string.presets_failed, why ?: e.javaClass.simpleName))
            }
        }
    }
    /** 存进预设列表，返回存成了几个；重名、名字太长的原 App 会拒绝并给出原因 */
    suspend fun keep(list: List<EqualizerPreset>) {
        var saved = 0
        var why: String? = null
        for (p in list) {
            val e = vm.saveImportedPreset(p)
            if (e == null) { saved++; delay(200) } else why = e   // 等它写完再存下一个
        }
        toast(if (saved == 0 && why != null) why else context.getString(R.string.presets_imported, saved, list.size))
    }

    val importer = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null) work(null) {
            // .vdc 按均衡器现在的段数换算，导入后可以直接编辑
            val eq = state as? EqualizerUiState.Success
            val vdc = eq?.let { withContext(Dispatchers.IO) { VdcImport.read(context, uri, it.bandMode, it.bandGains.map { b -> b.frequency }) } }
            keep(if (vdc != null) listOf(vdc) else files.import(uri))
        }
    }
    val exporter = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("application/json")) { uri ->
        val p = saving
        saving = null
        if (uri != null && p != null) work(R.string.preset_export_success) { files.export(p, uri) }
    }
    val exporterAll = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("application/json")) { uri ->
        if (uri != null) work(R.string.preset_export_success) { files.exportAll(mine, uri) }
    }

    SubPage(
        title = stringResource(R.string.presets_title), onBack = onBack,
        overlay = {
            val p = rememberLast(open)
            GlassSheet(title = p?.name.orEmpty(), visible = open != null, onDismiss = { open = null }, short = true) {
                fun act(job: (EqualizerPreset) -> Unit) { open = null; p?.let(job) }
                ActionRow(stringResource(R.string.presets_share), "square.and.arrow.up", {
                    act { work(null) { context.startActivity(files.share(it)) } }   // 原 App 给的就是系统分享面板
                }, first = true)
                ActionRow(stringResource(R.string.presets_to_file), "folder.fill", {
                    act { saving = it; exporter.launch("${it.name.replace(' ', '_')}_${it.bandMode.bandCount}band.ldp") }
                }, tint = TileColors.dialogue)
                ActionRow(stringResource(R.string.preset_copy_clipboard), "doc.on.doc", {
                    act { work(R.string.presets_copied) { files.copy(it) } }
                }, tint = TileColors.device)
                GlasmioListRow(
                    title = stringResource(R.string.dolby_geq_delete_preset), titleColor = GlasmioTheme.colors.destructive,
                    leading = { IconTile("trash", GlasmioTheme.colors.destructive) },
                    onClick = { act { deleting = it } }, showDisclosure = false,
                )
            }

            GlasmioAlertDialog(
                visible = deleting != null,
                onDismissRequest = { deleting = null },
                title = stringResource(R.string.presets_delete_title, rememberLast(deleting)?.name.orEmpty()),
                message = stringResource(R.string.presets_delete_hint),
                buttons = listOf(
                    GlasmioAlertButtonSpec(stringResource(R.string.cancel), { deleting = null }, role = GlasmioAlertButtonRole.Cancel),
                    GlasmioAlertButtonSpec(stringResource(R.string.dolby_geq_delete_preset), { deleting?.let { vm.deletePreset(it) }; deleting = null }, role = GlasmioAlertButtonRole.Destructive),
                ),
            )
        },
    ) {
        item { SectionHeader(stringResource(R.string.presets_import)) }
        item {
            GlassGroup {
                ActionRow(stringResource(R.string.presets_from_file), "square.and.arrow.down", { importer.launch("*/*") }, first = true)
                ActionRow(stringResource(R.string.import_from_clipboard), "doc.on.clipboard", { work(null) { keep(listOf(files.paste())) } })
            }
        }
        item { Footer(stringResource(R.string.presets_import_hint)) }

        item { SectionHeader(stringResource(R.string.presets_mine)) }
        if (mine.isEmpty()) {
            item { GlassGroup { GlasmioListRow(title = stringResource(R.string.presets_empty), subtitle = stringResource(R.string.presets_empty_hint), leading = { IconTile("slider.vertical.3", TileColors.leveler) }, showTopSeparator = false) } }
        } else {
            item {
                GlassGroup {
                    mine.forEachIndexed { i, p ->
                        GlasmioListRow(
                            title = p.name, detail = stringResource(R.string.eq_bands, p.bandMode.bandCount),
                            leading = { IconTile("slider.vertical.3", TileColors.accent) },
                            onClick = { open = p }, showTopSeparator = i > 0,
                        )
                    }
                }
            }
            item { GlassGroup { ActionRow(stringResource(R.string.presets_export_all), "square.and.arrow.up", { exporterAll.launch("dolby_presets_backup.ldp") }, first = true) } }
        }
    }
}
