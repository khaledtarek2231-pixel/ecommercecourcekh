import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/auth/verifycode.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class VerifycodeSginupController extends GetxController {
  gotosuccesssginup(String verif);
}

class VerifycodeSginupControllerImp extends VerifycodeSginupController {
  StatusRequest statusRequest = StatusRequest.none;
  String? email;
  VerifyCode verifyCode = VerifyCode(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  @override
  gotosuccesssginup(verif) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifyCode.verifY(email!, verif);
    // print(// "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.toNamed(AppRoutes.successsgin);
      } else {
        Get.defaultDialog(
            title: "Warning".tr,
            middleText: "Your VerifyCode Is Not Correct Try Again");
        // Get.toNamed(AppRoutes.verifycodesginup);
        // statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  @override
  void onInit() {
    email = Get.arguments["email"];
    super.onInit();
  }

  resend() {
    verifyCode.resend(email!);
  }
}
