import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/cart.dart';
import 'package:ecommercecourcekh/data/model/cartmodel.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ItemsdetailsController extends GetxController {}

class ItemsdetailsControllerImp extends ItemsdetailsController {
  late ItemsModel itemsmodel;
  CartModel? cartmodel;
  late StatusRequest statusRequest;
  CartData cartData = CartData(Get.find());
  int itemscount = 0;
  double totalprice = 0.0;
  int? selectedColorIndex;
  List<CartModel> data = [];

  MyServices myServices = Get.find();
  intialData() async {
    statusRequest = StatusRequest.loading;
    itemsmodel = Get.arguments['itemsmodel'];

    itemscount = await getitemscount(itemsmodel.itemsId.toString());

    // if (Get.arguments != null && Get.arguments['cartmodel'] is CartModel) {
    //   cartmodel = Get.arguments['cartmodel'];
    // }
    await getpriceitems(itemsmodel.itemsId.toString());
    statusRequest = StatusRequest.success;
    update();
  }

  addCart(String itemsid, String cartitemsprice) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.addcart(
        myServices.sharedPreferences.getString("id")!, itemsid, cartitemsprice);
    print(
        "====================================Hello=====Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        itemscount++;
        await getpriceitems(itemsid);
        update();

        Get.rawSnackbar(
            title: "Message For You".tr,
            messageText: Text("-This Item has been Added To Your Cart".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  deleteCart(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.deleteFromCart(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (itemscount > 0) {
        itemscount--;
        await getpriceitems(itemsid);
        update();
      }
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "Message For You".tr,
            messageText: Text("-This Item has been Deleted From Your Cart".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  getpriceitems(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.itemsprice(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print("🔍 Full response: $response");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['datacart']['status'] == 'success') {
        List dataresponse = response['datacart']['data'];
        data.clear();
        data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));

        totalprice = 0.0;
        for (dynamic item in dataresponse) {
          if (item['cart_itemsid'].toString() == itemsid) {
            totalprice =
                double.tryParse(item['totalitemsprice'].toString()) ?? 0.0;
            break;
          }
        }
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  resetdata() {
    itemscount = 0;
    totalprice = 0.0;
    data.clear();
  }

  refreshdata() async {
    if (cartmodel != null) {
      await getpriceitems(cartmodel!.cartItemsid.toString());
      await getpriceitems(cartmodel!.totalitemsprice.toString());
    }
    update();
  }

  Future<int> getitemscount(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.itemscount(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print("==========Controller $response==========");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest &&
        response['status'] == "success") {
      return response['data'];
    }
    return 0; // fallback default
  }

  List itemsdetails = [
    {"name": "Red".tr, "id": 1, "color": "red".tr},
    {"name": "Blue".tr, "id": 2, "color": "blue".tr},
    {"name": "Black".tr, "id": 3, "color": "black".tr},
  ];

  Color getColorFromString(String colorName) {
    switch (colorName.toLowerCase()) {
      case "red":
        return Colors.red;
      case "blue":
        return Colors.blue;
      case "black":
        return Colors.black;
      case "green":
        return Colors.green;
      case "yellow":
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  choiceColor(val) {
    selectedColorIndex = val;
    update();
  }

  @override
  void onInit() {
    intialData();
    super.onInit();
  }
}
