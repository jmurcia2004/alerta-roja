plugins {
    id("com.android.application")
    id("kotlin-android")
    // Plugin de Flutter (KTS)
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.alerta_bomberos"
    compileSdk = flutter.compileSdkVersion

    defaultConfig {
        applicationId = "com.example.alerta_bomberos"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // ✅ Fuerza Java 17 (necesario para AGP/Kotlin actuales)
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    buildTypes {
        // Debug: NO shrink ni minify
        getByName("debug") {
            isMinifyEnabled = false
            isShrinkResources = false
        }

        // Release: puedes activar shrink+minify cuando quieras
        getByName("release") {
            // isMinifyEnabled = true
            // isShrinkResources = true
            // proguardFiles(
            //     getDefaultProguardFile("proguard-android-optimize.txt"),
            //     "proguard-rules.pro"
            // )
        }
    }
}

// ✅ Fuerza Kotlin a usar JVM 17
kotlin {
    jvmToolchain(17)
}

flutter {
    // Ruta del módulo Flutter (no tocar)
    source = "../.."
}

dependencies {
    implementation("androidx.multidex:multidex:2.0.1")
}

