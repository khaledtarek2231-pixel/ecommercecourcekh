import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OnBoardingController extends GetxController {
  netx();
  onPageChange(int index);
}

class OnboardingControllerImp extends OnBoardingController {
  int CurrentPage = 0;
  late PageController pageController;
  MyServices myServices = Get.find();

  @override
  netx() {
    CurrentPage++;

    if (CurrentPage > onboardinglist.length - 1) {
      myServices.sharedPreferences.setString("step", "1");
      Get.offAllNamed(AppRoutes.login);
    } else {
      pageController.animateToPage(CurrentPage,
          duration: const Duration(microseconds: 900), curve: Curves.easeInOut);
    }
  }

  @override
  onPageChange(int index) {
    CurrentPage = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
