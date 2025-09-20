import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/forgetpassword/checkemail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ForgetPasswordController extends GetxController {
  checkemail();
  gotoverivecation();
}

class ForgetPasswordControllerImp extends ForgetPasswordController {
  CheckEmail checkEmail = CheckEmail(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email;
  StatusRequest statusRequest = StatusRequest.none;

  @override
  checkemail() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await checkEmail.postdata(email.text);
      print(
          "==========================================Controller $response===========================");
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.toNamed(AppRoutes.verifycode, arguments: {"email": email.text});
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
  gotoverivecation() {
    // Get.toNamed(AppRoutes.verifycode);
  }

  @override
  void onInit() {
    email = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }
}
