plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.djchany.panel"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.djchany.panel"
        minSdk = 24
        targetSdk = 34
        // 1.1.1 publicada = versionCode 4. Cada update debe subir este número.
        versionCode = 6
        versionName = "1.2.0"
    }

    // La llave sale de los secretos de GitHub (ver .github/workflows/build.yml).
    val ksFile = System.getenv("DJCHANY_KEYSTORE_FILE")
    signingConfigs {
        create("release") {
            if (ksFile != null) {
                storeFile = file(ksFile)
                storePassword = System.getenv("DJCHANY_KEYSTORE_PASSWORD")
                keyAlias = System.getenv("DJCHANY_KEY_ALIAS")
                keyPassword = System.getenv("DJCHANY_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            if (ksFile != null) signingConfig = signingConfigs.getByName("release")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
}

dependencies {
    implementation("androidx.appcompat:appcompat:1.7.0")
    implementation("androidx.activity:activity-ktx:1.9.3")
    implementation("androidx.webkit:webkit:1.12.1")
}
