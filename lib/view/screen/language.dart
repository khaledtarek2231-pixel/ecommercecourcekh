import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/locallization/changelocal.dart';
import 'package:ecommercecourcekh/view/widget/language/custombuttonlang.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyLanguage extends GetView<LocalController> {
  const MyLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("choose_lang".tr,
                style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(
              height: 15,
            ),
            CustomButtonLanguage(
                textbutton: "Arabic",
                onPressed: () {
                  controller.changelang("ar");

                  Get.toNamed(AppRoutes.onboarding);
                }),
            CustomButtonLanguage(
                textbutton: "English",
                onPressed: () {
                  controller.changelang("en");
                  Get.toNamed(AppRoutes.onboarding);
                }),
          ],
        ),
      ),
    );
  }
}
