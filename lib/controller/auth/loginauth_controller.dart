import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/checkinternet.dart';
import 'package:ecommercecourcekh/core/functions/fcmconfig.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/auth/loagin.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  gotosginup();
  gotoforgetpassword();
}

class LoginControllerImp extends LoginController {
  MyServices myServices = Get.find();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  late bool isshowPassword = true;
  StatusRequest statusRequest = StatusRequest.none;
  LoaginData loaginData = LoaginData(Get.find());

  var res;

  checknetwork() async {
    res = await checkInternet();
    print(res);
  }

  showPassword() {
    isshowPassword = isshowPassword == true ? false : true;
    update();
  }

  @override
  login() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await loaginData.loagind(email.text, password.text);
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          if (response['data']['users_approve'] == 1) {
            try {
              // محاولة تخزين القيم فقط إذا لم تكن null

              if (response['data']['users_id'] != null) {
                myServices.sharedPreferences
                    .setString("id", response['data']['users_id'].toString());
              } else {
                print("ID is null");
              }
              if (response['data']['users_name'] != null) {
                myServices.sharedPreferences
                    .setString("username", response['data']['users_name']);
              } else {
                print("Username is null");
              }
              if (response['data']['users_email'] != null) {
                myServices.sharedPreferences
                    .setString("email", response['data']['users_email']);
              } else {
                print("Email is null");
              }
              if (response['data']['users_phone'] != null) {
                myServices.sharedPreferences
                    .setString("phone", response['data']['users_phone']);
              } else {
                print("Phone is null");
              }

              // تخزين القيمة الثابتة

              myServices.sharedPreferences.setString("step", "2");

              // الانتقال إلى الصفحة الرئيسية
              await requestPermitoin();
              await fcmconfig();
              String userid = myServices.sharedPreferences.getString("id")!;
              await FirebaseMessaging.instance.subscribeToTopic("users");
              await FirebaseMessaging.instance.subscribeToTopic("users$userid");

              Get.toNamed(
                AppRoutes.homepage,
              );
            } catch (e) {
              // التعامل مع أي خطأ يحدث أثناء التخزين
              print("Error while saving data to SharedPreferences: $e");

              // عرض رسالة تنبيه للمستخدم
              Get.defaultDialog(
                  title: "Error".tr,
                  middleText:
                      "An error occurred while saving your data. Please try again."
                          .tr);
            }
          } else {
            Get.toNamed(AppRoutes.verifycodesginup,
                arguments: {"email": email.text});
          }
        } else {
          Get.defaultDialog(
              title: "Error".tr,
              middleText:
                  "There was an issue with the response from the server.".tr);
        }
      }

      update();
    }
  }

  myrequestpermissons() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      print('User granted provisional permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  gettoken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("==========================MyToke========================");
    print(token);
  }

  @override
  gotosginup() {
    Get.offNamed(AppRoutes.sginup);
  }

  @override
  void onInit() {
    // requestPermitoin();
    // fcmconfig();

    checknetwork();
    myrequestpermissons();
    gettoken();
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  gotoforgetpassword() {
    Get.toNamed(AppRoutes.forGetPassword);
  }
}
