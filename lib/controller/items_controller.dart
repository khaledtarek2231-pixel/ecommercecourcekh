import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/items.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';

abstract class ItemsController extends GetxController {
  initial();
  cangecate(int val, String categoryid);
  getalldata(String categoriesid);
  gotoItemsdetails(
    ItemsModel itemsmodel,
  );
}

class ItemsControllerImp extends MixSearchController {
  late StatusRequest statusRequest;
  MyServices myServices = Get.find();
  List categories = [];
  int? selectedcate;
  String? categid;
  String deliverytime = "";
  ItemsData itemsData = ItemsData(Get.find());
  RatingItemsData ratingItemsData = RatingItemsData(Get.find());
  List data = [];

  Map isRated = {}; // اسم أوضح

  void setrating(itemsid, val) async {
    isRated[itemsid] = val;
    update();
  }

  @override
  void onInit() {
    search = TextEditingController();
    initial();
    super.onInit();
  }

  initial() {
    deliverytime = myServices.sharedPreferences.getString("deliverytime")!;
    categories = Get.arguments['categories'];
    selectedcate = Get.arguments['selectedcate'];
    categid = Get.arguments['cateid'];
    getalldata(categid!);
  }

  cangecate(val, categoryid) {
    selectedcate = val;
    categid = categoryid;
    getalldata(categoryid);
    update();
  }

  getalldata(categoriesid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await itemsData.getdata(
        myServices.sharedPreferences.getString("id")!, categoriesid);
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  getrate(int itemsid, double rate) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await ratingItemsData.getrate(
        myServices.sharedPreferences.getString("id")!,
        itemsid.toString(),
        rate.toString());
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "Hello.".tr,
            messageText: Text("Thank You For Rate This Item".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  gotoYouNotifications() {
    Get.toNamed(AppRoutes.notificationPage);
  }

  gotoMyFavoret() {
    Get.toNamed(AppRoutes.myfavorite);
  }

  gotoItemsdetails(itemsmodel, cartmodel) {
    Get.toNamed(AppRoutes.itemsdetails,
        arguments: {"itemsmodel": itemsmodel, "cartmodel": cartmodel});
  }
}
