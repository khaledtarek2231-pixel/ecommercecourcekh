import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:get/get.dart';

transleatDataBase(coulmnar, coulmnen) {
  MyServices myServices = Get.find();

  if (myServices.sharedPreferences.getString("lang") == "ar") {
    return coulmnar;
  } else {
    return coulmnen;
  }
}
