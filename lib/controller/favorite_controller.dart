import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/favoritee.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  Map isFavorite = {};
  late StatusRequest statusRequest;
  FavoriteData favoriteData = FavoriteData(Get.find());
  MyServices myServices = Get.find();

  setFavorite(itemsid, val) {
    isFavorite[itemsid] = val;
    update();
  }

  addfavorite(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await favoriteData.addFavoritee(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "Favorite Updated".tr,
            messageText: Text("This Item has been Added To Your Favorite".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
  }

  removefa(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await favoriteData.removeFavoritee(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "Favorite Updated".tr,
            messageText: Text("This Item has been removed".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
  }
}
