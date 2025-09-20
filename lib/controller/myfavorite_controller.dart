import 'package:ecommercecourcekh/controller/home_controller.dart';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/myfavorite.dart';
import 'package:ecommercecourcekh/data/model/myfavoritemodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyfavoriteController extends MixSearchController {
  List<MyFavoriteModel> data = [];
  late StatusRequest statusRequest;
  MyfavoriteData myfavoriteData = MyfavoriteData(Get.find());
  MyServices myServices = Get.find();

  getalldata() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await myfavoriteData
        .getalldata(myServices.sharedPreferences.getString("id")!);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List responedata = response['data'];
        data.addAll(responedata.map(
          (e) => MyFavoriteModel.fromJson(e),
        ));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  deletefromfavorite(int favoriteid) {
    myfavoriteData.deletefromfavorite(favoriteid);

    data.removeWhere((element) => element.favoriteeId == favoriteid);
    Get.toNamed(AppRoutes.myfavorite);
    update();
  }

  gotoItemsdetails(itemsmodel) {
    Get.toNamed(AppRoutes.itemsdetails, arguments: {"itemsmodel": itemsmodel});
  }

  gotoYouNotifications() {
    Get.toNamed(AppRoutes.notificationPage);
  }

  gotoMyFavoret() {
    Get.toNamed(AppRoutes.myfavorite);
  }

  @override
  void onInit() {
    search = TextEditingController();
    getalldata();
    super.onInit();
  }
}
