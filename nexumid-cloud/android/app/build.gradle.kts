plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
    id("com.google.devtools.ksp")
}

// La llave de firma llega solo por variables de entorno (secretos de GitHub)
val llave: String? = System.getenv("NXC_KEYSTORE")?.takeIf { it.isNotBlank() }

android {
    namespace = "cl.nexumid.cloud"
    compileSdk = 35

    defaultConfig {
        applicationId = "cl.nexumid.cloud"
        minSdk = 26
        targetSdk = 35
        versionCode = (System.getenv("NXC_VERSION_CODE") ?: "1").toInt()
        versionName = "0.5.0"
        buildConfigField("int", "CORTE", System.getenv("NXC_CORTE") ?: "0")
        // Solo lo usa la prueba automática con un servidor de control propio
        buildConfigField("String", "CONTROL", "\"${System.getenv("NXC_CONTROL").orEmpty()}\"")
    }

    signingConfigs {
        if (llave != null) create("oficial") {
            storeFile = file(llave)
            storeType = "pkcs12"
            storePassword = System.getenv("NXC_KEYSTORE_PASS")
            keyAlias = System.getenv("NXC_KEY_ALIAS")
            keyPassword = System.getenv("NXC_KEYSTORE_PASS")
        }
    }

    buildTypes {
        debug {
            // Paquete aparte: la versión de pruebas nunca pisa a la oficial
            applicationIdSuffix = ".pruebas"
            versionNameSuffix = "-pruebas"
        }
        release {
            isMinifyEnabled = false
            ndk { abiFilters += listOf("arm64-v8a", "armeabi-v7a") }
            if (llave != null) signingConfig = signingConfigs.getByName("oficial")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
    buildFeatures { compose = true; buildConfig = true }
    // Comprimidas: la app baja más liviana
    packaging { jniLibs { useLegacyPackaging = true } }
    testOptions { unitTests.isReturnDefaultValues = true }
}

dependencies {
    // Conexión integrada; se genera con puente/compilar.sh
    implementation(files("libs/puente.aar"))
    implementation(platform("androidx.compose:compose-bom:2024.12.01"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-core")
    implementation("androidx.core:core-ktx:1.15.0")
    implementation("androidx.core:core-splashscreen:1.0.1")
    implementation("androidx.activity:activity-compose:1.9.3")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.8.7")
    implementation("androidx.lifecycle:lifecycle-viewmodel-compose:2.8.7")
    implementation("androidx.work:work-runtime-ktx:2.10.0")
    implementation("androidx.room:room-runtime:2.6.1")
    implementation("androidx.room:room-ktx:2.6.1")
    ksp("androidx.room:room-compiler:2.6.1")
    implementation("androidx.media3:media3-exoplayer:1.5.1")
    implementation("androidx.media3:media3-ui:1.5.1")
    implementation("androidx.media3:media3-datasource-okhttp:1.5.1")
    implementation("com.squareup.okhttp3:okhttp:4.12.0")
    implementation("io.coil-kt:coil-compose:2.7.0")
    implementation("dev.chrisbanes.haze:haze:1.2.2")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.8.1")

    testImplementation("junit:junit:4.13.2")
    testImplementation("org.json:json:20240303")
    testImplementation("com.squareup.okhttp3:mockwebserver:4.12.0")
}
