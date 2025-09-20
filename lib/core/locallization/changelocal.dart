import 'package:ecommercecourcekh/core/constant/apptheme.dart';
import 'package:ecommercecourcekh/core/functions/fcmconfig.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class LocalController extends GetxController {
  late Locale language;
  MyServices myServices = Get.find();
  ThemeData apptheme = themeEnglish;

  // changelang(String codelang) {
  //   Locale locale = Locale(codelang);
  //   myServices.sharedPreferences.setString("lang", codelang);
  //   apptheme = codelang == "ar" ? themeArbic : themeEnglish;
  //   Get.changeTheme(apptheme);
  //   Get.updateLocale(locale);
  //   update();
  // }

  void changelang(String codelang) async {
    await myServices.sharedPreferences.setString("lang", codelang);

    language = Locale(codelang);
    apptheme = codelang == "ar" ? themeArbic : themeEnglish;

    await Jiffy.setLocale(codelang);

    Get.changeTheme(apptheme);
    Get.updateLocale(language);

    update();
  }

  getPermissionForLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Get.snackbar("Hello", "Please select your Location");
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Get.snackbar("Hello",
            "Location permissions are permanently denied, we cannot request permissions.");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Get.snackbar("Hello", "Location permissions are denied");
    }
  }

  @override
  void onInit() {
    requestPermitoin();
    fcmconfig();
    getPermissionForLocation();
    String? sharedPrefLang = myServices.sharedPreferences.getString("lang");
    if (sharedPrefLang == "ar") {
      language = const Locale("ar");
      apptheme = themeArbic;
      Jiffy.setLocale("ar");
    } else if (sharedPrefLang == "en") {
      language = const Locale("en");
      apptheme = themeEnglish;
      Jiffy.setLocale("en");
    } else {
      language = Get.deviceLocale != null
          ? Locale(Get.deviceLocale!.languageCode)
          : const Locale("en");
    }

    super.onInit();
  }
}
