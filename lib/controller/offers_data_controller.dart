import 'package:ecommercecourcekh/controller/home_controller.dart';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/remot/offers.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OffersDataController extends MixSearchController {
  OffersData offersData = OffersData(Get.find());
  List<ItemsModel> data = [];
  late StatusRequest statusRequest;
  getdata() async {
    statusRequest = StatusRequest.loading;
    var response = await offersData.getOffersdata();
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdatama = response['data'];
        data.addAll(listdatama.map((e) => ItemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  @override
  void onInit() {
    search = TextEditingController();
    getdata();
    super.onInit();
  }
}
