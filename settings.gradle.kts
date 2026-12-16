pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "BoxiBot"

include(":app")          // Pantallas, servicio de WhatsApp y avisos
include(":core:engine")  // Motor de respuestas (Kotlin puro, sin Android)
include(":core:data")    // Guardado: configuración, estado de cada cliente, historial
