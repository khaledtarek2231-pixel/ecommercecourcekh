import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/orders/pendingorders.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PendingOrdersController extends GetxController {
  MyServices myServices = Get.find();
  PendingOrders pendingOrders = PendingOrders(Get.find());
  DeleteOrders deleteOrders = DeleteOrders(Get.find());
  List data = [];
  late StatusRequest statusRequest;
  late OrdersModel ordersModel;

  String getorderType(String val) {
    if (val == "0") {
      return "Delivery";
    } else {
      return "drive-in";
    }
  }

  String getpaymentMethod(String val) {
    if (val == "0") {
      return "Cash";
    } else {
      return "Card";
    }
  }

  String getStatusen(String val) {
    if (val == "0") {
      return "Await Approval";
    } else if (val == "1") {
      return "Your Order Has Been Prepared";
    } else if (val == "2") {
      return "Your order is ready to be picked up ";
    } else if (val == "3") {
      return "Your Order On The Way";
    } else {
      return "Archive";
    }
  }

  String getStatusar(String val) {
    if (val == "0") {
      return "في انتظار الموافقة";
    } else if (val == "1") {
      return "تم تجهيز طلبك";
    } else if (val == "2") {
      return "طلبك جاهز للاستلام ";
    } else if (val == "3") {
      return "طلبك في الطريق";
    } else {
      return "أرشيف";
    }
  }

  pendingO() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await pendingOrders
        .pendingOrders(myServices.sharedPreferences.getString("id")!);
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List datalist = response['data'];
        data.addAll(datalist.map((e) => OrdersModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  deleteOrder(String orderid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await deleteOrders.deleteOrders(orderid);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        refreshPendingOrdersData();
        Get.rawSnackbar(
            title: "Message For You".tr,
            messageText: Text(
                "-This Order has been Deleted From Your Pending Orders".tr,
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

  refreshPendingOrdersData() {
    pendingO();
  }

  @override
  void onInit() {
    pendingO();
    super.onInit();
  }
}
