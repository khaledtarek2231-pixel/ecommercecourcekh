import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/locallization/changelocal.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class SettingsControllerData extends GetxController {
  MyServices myServices = Get.find();
  LocalController localController = Get.find();

  // String? active;

  // changeStatusReq(val) {
  //   active = val;
  //   if (active == "ar") {
  //     localController.changelang("ar");
  //     update();
  //   } else {
  //     localController.changelang("en");
  //     update();
  //   }
  //   update();
  // }

  logOut() {
    String userid = myServices.sharedPreferences.getString("id")!;
    FirebaseMessaging.instance.unsubscribeFromTopic("users");
    FirebaseMessaging.instance.unsubscribeFromTopic("users$userid");
    myServices.sharedPreferences.clear();
    Get.offAllNamed(AppRoutes.login);
  }
}
