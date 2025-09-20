import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/forgetpassword/resetpassword.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ResetPasswordController extends GetxController {
  resetpassword();
  gotoSuccessResetpassword();
}

class ResetPasswordControllerImp extends ResetPasswordController {
  ResetPass resetPassword = ResetPass(Get.find());
  late TextEditingController password;
  late TextEditingController repassword;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  StatusRequest statusRequest = StatusRequest.none;
  String? email;
  late bool isshowpassword = true;
  late bool isshowrepassword = true;

  showPassword() {
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }

  showrePassword() {
    isshowrepassword = isshowrepassword == true ? false : true;
    update();
  }

  @override
  resetpassword() async {
    if (password.text != repassword.text) {
      return Get.defaultDialog(
          title: "Warning".tr,
          middleText:
              "Your Password Not Same Like Repassword Please Try Again".tr);
    }
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await resetPassword.postdata(email!, password.text);
      //  print(
      //     "==========================================Controller $response===========================");
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.toNamed(AppRoutes.successresetpassword);
        } else {
          Get.defaultDialog(
              title: "Warning".tr,
              middleText:
                  "There's Something Wrong With Your Phone Or Email Try Again"
                      .tr);
          statusRequest = StatusRequest.serverfailure;
        }
      }
      update();
    }
  }

  @override
  gotoSuccessResetpassword() {}

  @override
  void onInit() {
    email = Get.arguments["email"];
    password = TextEditingController();
    repassword = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    password.dispose();
    repassword.dispose();
    super.dispose();
  }
}
