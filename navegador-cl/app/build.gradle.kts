plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

// GitHub Actions pasa el número de compilación como versionCode.
val vc = (System.getenv("VERSION_CODE") ?: "1").toInt()

android {
    namespace = "cl.nexumid.navegadorcl"
    compileSdk = 34

    defaultConfig {
        applicationId = "cl.nexumid.navegadorcl"
        minSdk = 24
        targetSdk = 34
        versionCode = vc
        versionName = "1.0.$vc"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
    lint {
        abortOnError = false
        checkReleaseBuilds = false
    }
}

dependencies {
    // ProxyController (proxy para el WebView), scripts al inicio del documento
    implementation("androidx.webkit:webkit:1.11.0")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.8.1")
}
