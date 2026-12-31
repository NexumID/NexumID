plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
}

android {
    namespace = "cl.smartboxconnect.boxi"
    compileSdk = libs.versions.compileSdk.get().toInt()

    defaultConfig {
        // Distinto al Boxi Bot 4.x para poder instalar los dos y pasar la configuración.
        applicationId = "cl.smartboxconnect.boxi.prueba"
        minSdk = libs.versions.minSdk.get().toInt()
        targetSdk = libs.versions.targetSdk.get().toInt()
        versionCode = 520
        versionName = "5.2.0-prueba"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }

    buildFeatures {
        viewBinding = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
}

dependencies {
    implementation(project(":core:data")) // incluye :core:engine
    implementation(libs.bundles.ui)
}
