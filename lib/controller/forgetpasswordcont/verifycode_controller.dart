import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/forgetpassword/verifypassword.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class VerifycodeController extends GetxController {
  gotoresetpassword(String verif);
}

class VerifycodeControllerImp extends VerifycodeController {
  StatusRequest statusRequest = StatusRequest.none;
  String? email;
  VerifyPass verifyPass = VerifyPass(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  @override
  gotoresetpassword(verif) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifyPass.postdata(email!, verif);
    print(
        "==========================================Controller $response===khaleeeeeeeed========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.toNamed(AppRoutes.resetpassword, arguments: {"email": email});
      } else {
        Get.defaultDialog(
            title: "Wirning".tr, middleText: "There's Something Going Wrong");
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  @override
  void onInit() {
    email = Get.arguments["email"];
    super.onInit();
  }
}
