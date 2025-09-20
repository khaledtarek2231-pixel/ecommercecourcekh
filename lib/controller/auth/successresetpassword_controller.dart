import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class SuccessResetPasswordcontroller extends GetxController {
  gotologin();
}

class SuccessResetPasswordControllerImp extends SuccessResetPasswordcontroller {
  @override
  gotologin() {
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
