import 'dart:io';

import 'package:ecommercecourcekh/controller/homescreen_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/view/widget/custombuttomge.dart';
import 'package:ecommercecourcekh/view/widget/home/custombuttonappbarhome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomescreenControllerImp());
    return GetBuilder<HomescreenControllerImp>(
        builder: (controller) => Scaffold(
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: FloatingActionButton(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              onPressed: () {
                Get.toNamed(AppRoutes.cart);
              },
              child: const Icon(Icons.shopping_cart_checkout),
            ),
            bottomNavigationBar: const CustomButtonAppbarHome(),
            body: WillPopScope(
              child: controller.listpages.elementAt(controller.cureentpage),
              onWillPop: () {
                Get.defaultDialog(
                  title: "Warning",
                  middleText: "would you like to exit the app.?",
                  titleStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColor.black),
                  middleTextStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColor.red),
                  cancel: CustomButtomGe(
                    onPressed: () {
                      Get.back();
                    },
                    placeOrder: "No",
                    color: AppColor.black,
                  ),
                  confirm: CustomButtomGe(
                    onPressed: () {
                      exit(0);
                    },
                    placeOrder: "Yes",
                    color: AppColor.primaryColor,
                  ),
                );

                return Future.value(false);
              },
            )));
  }
}
































// Row(
//               children: [
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("Home"),
//                     ],
//                   ),
//                 ),
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("seetings"),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const Spacer(),
//             Row(
//               children: [
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("Home"),
//                     ],
//                   ),
//                 ),
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("seetings"),
//                     ],
//                   ),
//                 ),
//               ],
//             )