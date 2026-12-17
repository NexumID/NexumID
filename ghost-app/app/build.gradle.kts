plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.nexumid.ghost"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.nexumid.ghost"
        minSdk = 24
        targetSdk = 34
        versionCode = (project.findProperty("vc") as String?)?.toInt() ?: 1
        versionName = "1.0." + ((project.findProperty("vc") as String?) ?: "1")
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
    kotlinOptions { jvmTarget = "17" }
}

dependencies {
    implementation("androidx.webkit:webkit:1.11.0")
    implementation("androidx.browser:browser:1.8.0")
}
