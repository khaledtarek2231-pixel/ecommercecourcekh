import 'dart:async';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/data/datasource/remot/orders/detailsorder.dart';
import 'package:ecommercecourcekh/data/model/orderdetailsmodel.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrdersDetailsPending extends GetxController {
  late OrdersModel ordersModel;
  StatusRequest statusRequest = StatusRequest.loading;
  Position? mycurentlo;
  CameraPosition? getposition;
  List<Marker> markers = [];
  Completer<GoogleMapController>? completcontroller;
  List<CartOrderDetailsModel> data = [];

  DetailsOrdersData detailsOrdersData = DetailsOrdersData(Get.find());

  getmylocation() async {
    if (ordersModel.ordersType == 0 && ordersModel.addressId != null) {
      getposition = CameraPosition(
        target: LatLng(double.parse(ordersModel.addressLat.toString()),
            double.parse(ordersModel.addressLang.toString())),
        zoom: 13.4746,
      );
      markers.add(Marker(
          markerId: const MarkerId("1"),
          position: LatLng(double.parse(ordersModel.addressLat.toString()),
              double.parse(ordersModel.addressLang.toString()))));
      statusRequest = StatusRequest.none;
      update();
    }
  }

  getmydetailsOrder() async {
    statusRequest = StatusRequest.loading;
    var response =
        await detailsOrdersData.detailsOrders(ordersModel.ordersId.toString());
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map(
          (e) => CartOrderDetailsModel.fromJson(e),
        ));
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  @override
  void onInit() {
    ordersModel = Get.arguments['ordersmodel'];
    getmylocation();
    getmydetailsOrder();
    super.onInit();
  }
}
