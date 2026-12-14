package org.lunaris.dolby.glass

import android.util.Log
import java.io.File
import java.io.FileWriter
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * 排查用：这台手机上 App 的 logcat 输出被系统吞掉了，所以把日志写进 App 自己的目录。
 * 平时不写；root 建一个 /data/user/0/org.lunaris.dolby/files/dbg.on 才开始写到同目录的 dbg.log。
 * 文件超过 1 MB 就从头再写。
 */
object DbgLog {
    private const val PATH = "/data/user/0/org.lunaris.dolby/files/dbg.log"
    private const val ON = "/data/user/0/org.lunaris.dolby/files/dbg.on"
    private val fmt = SimpleDateFormat("HH:mm:ss.SSS", Locale.US)

    @JvmStatic
    @Synchronized
    fun write(tag: String?, msg: String?) {
        try {
            if (!File(ON).exists()) return
            val f = File(PATH)
            f.parentFile?.mkdirs()
            val append = f.length() < 1_000_000
            FileWriter(f, append).use {
                it.write("${fmt.format(Date())} [${Thread.currentThread().name}] $tag: $msg\n")
            }
        } catch (_: Throwable) {
        }
    }

    @JvmStatic fun d(tag: String?, msg: String?): Int { write(tag, msg); return Log.d(tag, msg ?: "") }
    @JvmStatic fun i(tag: String?, msg: String?): Int { write(tag, msg); return Log.i(tag, msg ?: "") }
    @JvmStatic fun w(tag: String?, msg: String?): Int { write(tag, "W " + msg); return Log.w(tag, msg ?: "") }
    @JvmStatic fun e(tag: String?, msg: String?): Int { write(tag, "E " + msg); return Log.e(tag, msg ?: "") }
}
