import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/orders/archive.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:get/get.dart';

class ArchiveOrdersController extends GetxController {
  MyServices myServices = Get.find();
  ArchiveOrdersData archiveOrdersData = ArchiveOrdersData(Get.find());
  RatingOrdersData ratingOrdersData = RatingOrdersData(Get.find());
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

  String getStatus(String val) {
    if (val == "0") {
      return "Await Approval";
    } else if (val == "1") {
      return "Your Order Has Been Pereper";
    } else if (val == "2") {
      return "Your Order Ready to Picked Up ";
    } else if (val == "3") {
      return "Your Order On The Way";
    } else {
      return "Archive";
    }
  }

  pendingO() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await archiveOrdersData
        .archiveOrders(myServices.sharedPreferences.getString("id")!);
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

  ratingOrders(String orderid, String note, double rate) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await ratingOrdersData.ratingOrders(orderid.toString(), note, rate);
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      await Future.delayed(const Duration(seconds: 1));

      if (response['status'] == "success") {
        pendingO();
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
