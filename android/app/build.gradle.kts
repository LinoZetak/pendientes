import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Guía 13 - 3.2: credenciales de firma leídas desde android/key.properties
// (archivo fuera del control de versiones, ver android/.gitignore).
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "pe.edu.unsaac.ds2.pendientes"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Guía 13 - 2.1: identificador único en formato de dominio inverso.
        // Es el mismo dominio que el Bundle ID de iOS. NO cambiar tras publicar.
        applicationId = "pe.edu.unsaac.ds2.pendientes"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // versionCode / versionName salen de pubspec.yaml (version: X.Y.Z+N)
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Guía 13 - 2.4 / rúbrica: flavors para separar desarrollo y producción.
    // dev y prod se pueden instalar a la vez en el mismo celular (IDs distintos).
    //   flutter run --flavor dev
    //   flutter build appbundle --release --flavor prod
    buildFeatures {
        resValues = true // necesario para resValue("string", "app_name", ...)
    }
    flavorDimensions += "entorno"
    productFlavors {
        create("dev") {
            dimension = "entorno"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "Pendientes DEV")
        }
        create("prod") {
            dimension = "entorno"
            resValue("string", "app_name", "Pendientes")
        }
    }

    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            // Si existe key.properties se firma con la upload key;
            // si no (p. ej. en otra PC), cae a la firma debug para poder probar.
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
            isMinifyEnabled = true
            isShrinkResources = true
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
