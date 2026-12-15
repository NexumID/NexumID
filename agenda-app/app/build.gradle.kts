plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

val vc = (project.findProperty("vc") ?: "1").toString()

android {
    namespace = "com.miagenda.app"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.miagenda.app"
        minSdk = 26
        targetSdk = 34
        versionCode = vc.toInt()
        versionName = "1.0.$vc"
    }

    buildTypes {
        release {
            // La firma la hace el workflow (.github/workflows/agenda-app-apk.yml).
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

// Sin librerías externas: solo Android + Kotlin, para que compile fácil en AndroidIDE.
dependencies {
}
