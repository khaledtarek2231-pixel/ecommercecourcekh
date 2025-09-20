import 'package:ecommercecourcekh/controller/cart_data_controller.dart';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/address/address.dart';
import 'package:ecommercecourcekh/data/datasource/remot/checkout.dart';
import 'package:ecommercecourcekh/data/model/addressmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/functions/handlingdatacont.dart';

class CheckoutController extends GetxController {
  CartDataController cartDataController = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  AddressData addressData = AddressData(Get.find());
  CheckoutOrders checkoutOrders = CheckoutOrders(Get.find());
  MyServices myServices = Get.find();
  List<AddressModel> dataAddress = [];
  String paymentMethod = "";
  String deliveryMethod = "";
  String addressid = "0";
  late String periceorders;
  late String couponid;
  late String couponDisscount;
  late TextEditingController cardName;
  late TextEditingController cardNumber;
  late TextEditingController exDate;
  late TextEditingController cvCode;

  getMyPaymentMethod(String val) {
    paymentMethod = val;
    update();
  }

  getMyDeliveryMethod(String val) {
    deliveryMethod = val;
    update();
  }

  getMyAddressLocation(String val) {
    addressid = val;
    update();
  }

  getMyaddressloca() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addressData
        .getAddressData(myServices.sharedPreferences.getString("id")!);
    print("Response is $response");

    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List dataadresslocation = response['data'];
        dataAddress
            .addAll(dataadresslocation.map((e) => AddressModel.fromJson(e)));
        addressid = dataAddress[0].addressId.toString();
      } else {
        dataAddress = [];
        // Get.defaultDialog(
        //     title: "Wirning",
        //     middleText:
        //         "There's Something Wrong With Your Phone Or Email Try Again");
        // statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  checkoutOrderss() async {
    if (paymentMethod.isEmpty) {
      return Get.snackbar("Wirning".tr, "You Have to Select Your Payment".tr);
    }

    if (deliveryMethod.isEmpty) {
      return Get.snackbar(
          "Wirning".tr, "You Have to Select Your delivery Method".tr);
    }

    if (dataAddress.isEmpty) {
      return Get.snackbar("Wirning".tr, "You Have to Add Your Address".tr);
    }
    statusRequest = StatusRequest.loading;
    update();
    Map data = {
      "userid": myServices.sharedPreferences.getString("id"),
      "addressid": addressid.toString(),
      "orderstype": deliveryMethod.toString(),
      "pricedelivery": "10",
      "ordersprice": periceorders.toString(),
      "couponid": couponid,
      "couponDisscount": couponDisscount.toString(),
      "paymentmethod": paymentMethod.toString(),
    };
    var response = await checkoutOrders.checkout(data);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.offAllNamed(AppRoutes.homepage);
        Get.snackbar(
            "Successfully".tr, "Your Order has been Successfully Placed".tr);
      } else {
        statusRequest = StatusRequest.none;
        Get.snackbar("Error".tr, "Please Try Again".tr);
      }
    }
    update();
  }

  @override
  void onInit() {
    couponid = Get.arguments['couponid'];
    periceorders = Get.arguments['periceorder'];
    couponDisscount = Get.arguments['couponDisscount'].toString();
    getMyaddressloca();
    cardName = TextEditingController();
    cardNumber = TextEditingController();
    exDate = TextEditingController();
    cvCode = TextEditingController();
    super.onInit();
  }
}
