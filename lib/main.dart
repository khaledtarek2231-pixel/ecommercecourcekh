import 'dart:io';
import 'package:ecommercecourcekh/binding.dart';
import 'package:ecommercecourcekh/core/locallization/changelocal.dart';
import 'package:ecommercecourcekh/core/locallization/translation.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/accesstoken.dart';
import 'package:ecommercecourcekh/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  await getAccessToken();
  // await fcmconfig();
  // await requestPermitoin();
  Get.put(LocalController());
  runApp(const MyApp());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocalController>(
        builder: (controller) => GetMaterialApp(
              key: ValueKey(controller.language.languageCode),
              translations: MyTransaction(),
              locale: controller.language,
              debugShowCheckedModeBanner: false,
              title: 'Ecommerce',
              theme: controller.apptheme,
              initialBinding: MyBinding(),
              getPages: routes,
            ));
  }
}

// flutter create -t app ecommercecourcekh_new



// app/gradle



// plugins {
//     id 'com.android.application'
//     id 'kotlin-android'
//     id 'dev.flutter.flutter-gradle-plugin' version '1.2.0' // ضيف version هنا
//     id 'com.google.gms.google-services'
// }

// android {
//     namespace = "com.example.ecommercecourcekh"
//     compileSdk = 33 // أو flutter.compileSdkVersion
//     ndkVersion = "25.1.8937393"

//     defaultConfig {
//         applicationId "com.example.ecommercecourcekh"
//         minSdkVersion flutter.minSdkVersion
//         targetSdkVersion 33
//         versionCode flutter.versionCode
//         versionName flutter.versionName
//         multiDexEnabled true
//     }

//     compileOptions {
//         sourceCompatibility JavaVersion.VERSION_1_8
//         targetCompatibility JavaVersion.VERSION_1_8
//     }

//     kotlinOptions {
//         jvmTarget = "1.8"
//     }

//     buildTypes {
//         release {
//             signingConfig signingConfigs.debug
//         }
//     }
// }

// dependencies {
//     implementation platform('com.google.firebase:firebase-bom:32.2.0')
//     implementation 'com.google.firebase:firebase-messaging'
//     implementation 'com.google.firebase:firebase-analytics'
//     implementation 'com.google.firebase:firebase-auth'
//     implementation 'com.google.firebase:firebase-firestore'
//     implementation 'androidx.multidex:multidex:2.0.1'
// }



// Android


// buildscript {
//     repositories {
//         google()  // تأكد من وجود google() هنا
//         mavenCentral()
//     }
//     dependencies {
//         classpath 'com.google.gms:google-services:4.4.2' // تأكد من إضافة هذا السطر

//     }
// }

// allprojects {
//     repositories {
//         google()
//         mavenCentral()
//     }
// }

// rootProject.buildDir = "../build"
// subprojects {
//     project.buildDir = "${rootProject.buildDir}/${project.name}"
// }
// subprojects {
//     project.evaluationDependsOn(":app")
// }

// tasks.register("clean", Delete) {
//     delete rootProject.buildDir
// }






// pluginManagement {
//     def flutterSdkPath = {
//         def properties = new Properties()
//         file("local.properties").withInputStream { properties.load(it) }
//         def flutterSdkPath = properties.getProperty("flutter.sdk")
//         assert flutterSdkPath != null, "flutter.sdk not set in local.properties"
//         return flutterSdkPath
//     }()

//     includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

//     repositories {
//         google()
//         mavenCentral()
//         gradlePluginPortal()
//     }
// }

// plugins {
//     id "dev.flutter.flutter-plugin-loader" version "1.0.0"
//     id "com.android.application" version "8.1.0" apply false
//     // START: FlutterFire Configuration
//     id "com.google.gms.google-services" version "4.3.15" apply false
//     // END: FlutterFire Configuration
//     id "org.jetbrains.kotlin.android" version "1.8.22" apply false
// }

// include ":app"



    // إعادة تعريف التحقق من الشهادات لتجاوزها
