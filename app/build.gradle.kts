plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlin.android)
}

android {
    namespace = "cl.smartboxconnect.boxi"
    compileSdk = libs.versions.compileSdk.get().toInt()

    defaultConfig {
        // Distinto al Boxi Bot 4.x para poder instalar los dos y pasar la configuración.
        applicationId = "cl.smartboxconnect.boxi"
        minSdk = libs.versions.minSdk.get().toInt()
        targetSdk = libs.versions.targetSdk.get().toInt()
        versionCode = 531
        versionName = "5.3.1"
    }

    // «normal» se instala encima de tu Boxi de siempre. «prueba» es una app aparte
    // que parte respondiendo solo a los contactos de prueba.
    flavorDimensions += "uso"
    productFlavors {
        create("normal") { dimension = "uso" }
        create("prueba") {
            dimension = "uso"
            applicationIdSuffix = ".prueba"
            versionNameSuffix = "-prueba"
        }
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
