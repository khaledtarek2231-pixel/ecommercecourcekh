import 'package:ecommercecourcekh/controller/onboarding_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDotOnBoarding extends StatelessWidget {
  const CustomDotOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingControllerImp>(
      builder: (controller) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...List.generate(
              onboardinglist.length,
              (index) => AnimatedContainer(
                    margin: const EdgeInsets.all(4),
                    duration: const Duration(milliseconds: 900),
                    width: controller.CurrentPage == index ? 30 : 10,
                    height: 8,
                    decoration: BoxDecoration(
                        color: controller.CurrentPage == index
                            ? AppColor.primaryColor
                            : AppColor.redtwo,
                        borderRadius: BorderRadius.circular(10)),
                  )),
        ],
      ),
    );
  }
}
