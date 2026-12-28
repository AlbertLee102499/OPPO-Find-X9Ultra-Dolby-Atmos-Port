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
        versionCode = 20000   // 和模块的 versionCode 一样：2.0.0 → 20000，2.1.3 → 20103
        versionName = "2.0.0"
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

dependencies {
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
