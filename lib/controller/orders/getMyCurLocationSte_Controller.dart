import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/google_maps_polyline.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/orders/detailsorder.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TracingGetMyStreamLocationController extends GetxController {
  late OrdersModel ordersModel;
  StatusRequest statusRequest = StatusRequest.success;
  Position? mycurentlo;
  CameraPosition? getposition;
  List<Marker> markers = [];
  GoogleMapController? gmc;
  // List<CartOrderDetailsModel> data = [];
  StreamSubscription<Position>? streamSubscription;
  DetailsOrdersData detailsOrdersData = DetailsOrdersData(Get.find());
  double? destanceLat;
  double? destanceLong;
  double? currentLat;
  double? currentLong;

  MyServices myServices = Get.find();

  getMyStreamLocation() async {
    if (ordersModel.ordersType == 0 && ordersModel.addressId != null) {
      getposition = CameraPosition(
        target: LatLng(double.parse(ordersModel.addressLat.toString()),
            double.parse(ordersModel.addressLang.toString())),
        zoom: 13.4746,
      );
      markers.add(Marker(
          markerId: const MarkerId("UserLocation"),
          position: LatLng(double.parse(ordersModel.addressLat.toString()),
              double.parse(ordersModel.addressLang.toString()))));

      streamSubscription =
          Geolocator.getPositionStream().listen((Position? position) {
        print(
            "============================GetMyLatitude===========================");

        print(position!.latitude);
        print(position.longitude);
        currentLat = position.latitude;
        currentLong = position.longitude;
        print(
            "============================GetMyLongitude===========================");
        if (gmc != null) {
          gmc!.animateCamera(
              CameraUpdate.newLatLng(LatLng(currentLat!, currentLong!)));
        }
        markers.removeWhere((element) => element.markerId.value == "dest");

        markers.add(Marker(
          markerId: const MarkerId("dest"),
          position: LatLng(position.latitude, position.longitude),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        ));
        update();

        if (polylineSet.isEmpty) {
          getmyPolyLinePoints();
        }
      });

      statusRequest = StatusRequest.none;
      update();
    }
  }

  // userOrderDeliveryOnGoogleMap() async {
  //   await Future.delayed(Duration(seconds: 2));
  //   timer = Timer.periodic(
  //     Duration(seconds: 10),
  //     (timer) {
  //       FirebaseFirestore.instance
  //           .collection("Delivery")
  //           .doc(ordersModel.ordersId.toString())
  //           .set({
  //         "currentLat": currentLat,
  //         "currentLng": currentLong,
  //         "deliveryID": myServices.sharedPreferences.getString("id"),
  //       });
  //     },
  //   );
  // }

  getLocationForDelivery() async {
    FirebaseFirestore.instance
        .collection("Delivery")
        .doc(ordersModel.ordersId.toString())
        .snapshots()
        .listen(
      (event) {
        if (event.exists) {
          destanceLat = event.get("currentLat");
          destanceLong = event.get("currentLng");
          getMyStreamLocation();
        }
      },
    );
  }

  // updataDeliveryLocation(newlat, newlng) async {
  //   markers.removeWhere((element) => element.markerId.value == "dest");
  //   markers.add(Marker(
  //     markerId: const MarkerId("dest"),
  //     position: LatLng(newlat, newlng),
  //     icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
  //   ));
  //   update();
  // }

  getmyPolyLinePoints() async {
    destanceLat = double.parse(ordersModel.addressLat.toString());
    destanceLong = double.parse(ordersModel.addressLang.toString());
    getPolyLinePoints(currentLat, currentLong, destanceLat, destanceLong);
    update();
  }

  @override
  void onInit() {
    ordersModel = Get.arguments['ordersmodel'];
    getLocationForDelivery();
    getmyPolyLinePoints();
    super.onInit();
  }

  @override
  void onClose() {
    gmc!.dispose();
    streamSubscription!.cancel();

    super.onClose();
  }
}
