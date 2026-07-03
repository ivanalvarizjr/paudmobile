plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.sewa_mobil.sewa_mobil"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"  // ← Tambahkan ini
    
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11  // ← Ubah dari 1_8 ke 11
        targetCompatibility = JavaVersion.VERSION_11  // ← Ubah dari 1_8 ke 11
    }

    kotlinOptions {
        jvmTarget = "11"  // ← Ubah dari "1.8" ke "11"
    }

    defaultConfig {
        applicationId = "com.sewa_mobil.sewa_mobil"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {}