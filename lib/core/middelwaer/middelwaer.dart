import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyMiddelwaer extends GetMiddleware {
  @override
  int? get priority => 1;
  MyServices myServices = Get.find();
  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedPreferences.getString("step") == "2") {
      return const RouteSettings(name: AppRoutes.homepage);
    }

    if (myServices.sharedPreferences.getString("step") == "1") {
      return const RouteSettings(name: AppRoutes.login);
    }
    return null;
  }
}
