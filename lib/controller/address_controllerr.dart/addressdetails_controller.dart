import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/address/address.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../core/functions/handlingdatacont.dart';

class AddressDetailsController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  late TextEditingController name;
  late TextEditingController city;
  late TextEditingController street;
  String? lat;
  String? lang;
  AddressData addressData = AddressData(Get.find());
  MyServices myServices = Get.find();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  List data = [];

  getMyLatAndLang() {
    lat = Get.arguments["lat"] ?? "0.0";
    lang = Get.arguments["lang"] ?? "0.0";
    print(lat);
    print(lang);
    name = TextEditingController();
    city = TextEditingController();
    street = TextEditingController();
  }

  addAddress() async {
    if (formstate.currentState != null && formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await addressData.addAddress(
          myServices.sharedPreferences.getString("id")!,
          name.text,
          city.text,
          street.text,
          lat!,
          lang!);
      print(
          "==========================================Controller $response===========================");
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.offAllNamed(
            AppRoutes.homepage,
          );
          return Get.snackbar("Successfully".tr,
              "Your Address Has Been Added To Your Order".tr);
        } else {
          statusRequest = StatusRequest.serverfailure;
        }

        update();
      }
    }
  }

  @override
  void onInit() {
    getMyLatAndLang();
    super.onInit();
  }
}
