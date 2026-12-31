import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipInputStream
import java.util.zip.ZipOutputStream

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.plugin.compose")
}

android {
    namespace = "org.lunaris.dolby"
    compileSdk { version = release(37) { minorApiLevel = 1 } }
    defaultConfig {
        applicationId = "org.lunaris.dolby"
        minSdk = 35
        targetSdk = 36
        versionCode = 20191   // 和模块的 versionCode 一样：2.1.0 → 20100，2.1.3 → 20103
        versionName = "2.2.0-test1"
        ndk { abiFilters += "arm64-v8a" }   // 模块只支持 64 位 ARM 的机型
    }
    buildTypes {
        release {
            // 原 App 的类在打包后才加进来：proguard-orig.pro 把它们引用的库类整类保留，其余没用到的才裁掉
            isMinifyEnabled = true
            isShrinkResources = false   // 原代码按名字取资源，资源不能裁
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-orig.pro")
            signingConfig = signingConfigs.getByName("debug")
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_21
        targetCompatibility = JavaVersion.VERSION_21
    }
    packaging { resources { excludes += setOf("META-INF/*.kotlin_module") } }
    lint { checkReleaseBuilds = false; abortOnError = false }
}

// Glasmio 用的形状库（io.github.kyant0:shapes，Apache License 2.0）只改一处：Capsule 默认用标准半圆的圆头。
// 原来默认是连续曲率，形状是一条自由曲线；开关、分段、按钮都拿它裁剪和填色，GPU 每帧都要先细分曲线或画遮罩。
// 改法是把 Capsule.class 里默认参数引用的枚举名 Continuous 换成 Circular，其余类原样。
val shapesAar: Configuration by configurations.creating {
    isTransitive = false
    isCanBeConsumed = false
    attributes { attribute(Usage.USAGE_ATTRIBUTE, objects.named(Usage.JAVA_RUNTIME)); attribute(Category.CATEGORY_ATTRIBUTE, objects.named(Category.LIBRARY)) }
}
configurations.matching { it.name.endsWith("Classpath") }.configureEach {
    exclude(group = "io.github.kyant0", module = "shapes")
    exclude(group = "io.github.kyant0", module = "shapes-android")
}
val patchShapes by tasks.registering {
    val aar: FileCollection = shapesAar
    val out = layout.buildDirectory.file("shapes/shapes-circular.jar")
    inputs.files(aar); outputs.file(out)
    doLast {
        fun utf8(s: String) = byteArrayOf(1, 0, s.length.toByte()) + s.toByteArray()   // 常量池里的一条字符串
        val old = utf8("Continuous"); val new = utf8("Circular")
        val classes = ZipFile(aar.singleFile).use { z -> z.getInputStream(z.getEntry("classes.jar")).readBytes() }
        ZipOutputStream(out.get().asFile.outputStream()).use { o ->
            val z = ZipInputStream(classes.inputStream())
            while (true) {
                val e = z.nextEntry ?: break
                var b = z.readBytes()
                if (e.name == "com/kyant/shapes/Capsule.class") {
                    val at = (0..b.size - old.size).filter { i -> old.indices.all { b[i + it] == old[it] } }
                    check(at.size == 1) { "Capsule.class 和预期不同：${at.size} 处" }
                    b = b.copyOfRange(0, at[0]) + new + b.copyOfRange(at[0] + old.size, b.size)
                }
                o.putNextEntry(ZipEntry(e.name)); o.write(b); o.closeEntry()
            }
        }
    }
}

dependencies {
    shapesAar("io.github.kyant0:shapes-android:1.2.1")
    implementation(files(patchShapes))

    // 原 App 的类：只用来编译（打包时把原 dex 原样放进 APK）
    compileOnly(files("libs/orig-api.jar"))

    val glasmio = "0.1.6"
    implementation("io.github.neoruaa.glasmio:glasmio-core:$glasmio")
    implementation("io.github.neoruaa.glasmio:glasmio-glass:$glasmio")
    implementation("io.github.neoruaa.glasmio:glasmio-ui:$glasmio")
    implementation("io.github.neoruaa.glasmio:glasmio-scaffold:$glasmio")
    implementation("io.github.neoruaa.glasmio:glasmio-icons:$glasmio")

    implementation(platform("androidx.compose:compose-bom:2026.09.00"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.foundation:foundation")
    // 和原 App 一致的版本：原页面是按这些版本编出来的
    implementation("androidx.compose.material3:material3:1.5.0-alpha24")
    implementation("androidx.compose.material:material-icons-extended:1.7.8")
    implementation("androidx.activity:activity-compose:1.13.0")
    implementation("androidx.lifecycle:lifecycle-viewmodel-compose:2.10.0")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.10.0")
    implementation("androidx.lifecycle:lifecycle-process:2.10.0")
    implementation("androidx.navigation:navigation-compose:2.9.8")
    implementation("androidx.core:core-ktx:1.18.0")
    implementation("androidx.profileinstaller:profileinstaller:1.4.0")
    implementation("androidx.emoji2:emoji2:1.4.0")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.10.2")
}
