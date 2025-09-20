import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/auth/sginup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class SginUpController extends GetxController {
  signIn();
  gotologin();
}

class SignUpControllerImp extends SginUpController {
  late TextEditingController username;
  late TextEditingController password;
  late TextEditingController email;
  late TextEditingController phone;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  SignUpData signUpData = SignUpData(Get.find());
  StatusRequest statusRequest = StatusRequest.none;
  List data = [];
  late bool isshowpassword = true;
  showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }

  @override
  signIn() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await signUpData.signUp(
          username.text, password.text, email.text, phone.text);
      print(
          "==========================================Controller $response===========================");
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.toNamed(AppRoutes.verifycodesginup,
              arguments: {"email": email.text});
        } else {
          Get.defaultDialog(
              title: "Warning".tr,
              middleText:
                  "There's Something Wrong With Your Phone Or Email Try Again"
                      .tr);
          statusRequest = StatusRequest.none;
        }
      }
      update();
    }
  }

  @override
  gotologin() {
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onInit() {
    super.onInit();
    username = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
  }

  @override
  void dispose() {
    username.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }
}
