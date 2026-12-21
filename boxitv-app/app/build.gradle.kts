import java.util.Properties

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

val boxi = Properties().apply {
    val f = rootProject.file("boxitv.properties")
    if (f.exists()) f.inputStream().use { load(it) }
}
// Firma: primero keystore.properties (para compilar en tu PC / AndroidIDE), si no, variables de GitHub Actions
val ks = Properties().apply {
    val f = rootProject.file("keystore.properties")
    if (f.exists()) f.inputStream().use { load(it) }
}
val ksFile: String? = ks.getProperty("storeFile") ?: System.getenv("BOXI_KEYSTORE")
val vCode: Int = (System.getenv("BOXI_VERSION_CODE") ?: boxi.getProperty("VERSION_CODE", "1")).toInt()
val vName: String = boxi.getProperty("VERSION_NAME", "1.0.0")

android {
    namespace = "cl.smartboxconnect.boxitv"
    compileSdk = 35

    defaultConfig {
        applicationId = "cl.smartboxconnect.boxitv"
        minSdk = 21
        targetSdk = 34
        // Solo las pruebas automáticas de push ofrecen un acceso de diagnóstico sin panel.
        buildConfigField("boolean", "TEST_CATALOG", (System.getenv("GITHUB_EVENT_NAME") == "push").toString())
        versionCode = vCode
        versionName = vName
        buildConfigField("String", "CONFIG_URL", "\"${boxi.getProperty("CONFIG_URL", "")}\"")
        buildConfigField("String", "UPDATE_URL", "\"${boxi.getProperty("UPDATE_URL", "")}\"")
    }

    signingConfigs {
        create("boxi") {
            if (ksFile != null) {
                storeFile = file(ksFile)
                storePassword = ks.getProperty("storePassword") ?: System.getenv("BOXI_KEYSTORE_PASSWORD")
                keyAlias = ks.getProperty("keyAlias") ?: System.getenv("BOXI_KEY_ALIAS")
                keyPassword = ks.getProperty("keyPassword") ?: System.getenv("BOXI_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = if (ksFile != null) signingConfigs.getByName("boxi") else signingConfigs.getByName("debug")
        }
        debug {
            if (ksFile != null) signingConfig = signingConfigs.getByName("boxi")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
    buildFeatures { buildConfig = true }
    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }
}

dependencies {
    val media3 = "1.5.1"
    implementation("androidx.core:core-ktx:1.15.0")
    implementation("androidx.appcompat:appcompat:1.7.0")
    implementation("androidx.recyclerview:recyclerview:1.3.2")
    implementation("androidx.lifecycle:lifecycle-runtime-ktx:2.8.7")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.8.1")
    implementation("androidx.media3:media3-exoplayer:$media3")
    implementation("androidx.media3:media3-exoplayer-hls:$media3")
    implementation("androidx.media3:media3-ui:$media3")
    implementation("androidx.media3:media3-datasource-okhttp:$media3")
    implementation("com.squareup.okhttp3:okhttp:4.12.0")
    implementation("io.coil-kt:coil:2.7.0")
    implementation("com.google.zxing:core:3.3.3")
}
