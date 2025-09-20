import 'dart:async';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddADDressController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  Position? mycurentlo;
  CameraPosition? getposition;
  List<Marker> markers = [];
  double? lat;
  double? lang;
  Completer<GoogleMapController>? completcontroller;

  static const CameraPosition kLake = CameraPosition(
      bearing: 192.8334901395799,
      target: LatLng(37.43296265331129, -122.08832357078792),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414);

  getmycurentlocation() async {
    mycurentlo = await Geolocator.getCurrentPosition();
    getposition = CameraPosition(
      target: LatLng(mycurentlo!.latitude, mycurentlo!.longitude),
      zoom: 13.4746,
    );
    getYourPosition(LatLng(mycurentlo!.latitude, mycurentlo!.longitude));
    statusRequest = StatusRequest.none;
    update();
  }

  getYourPosition(LatLng latlng) {
    markers.clear();
    markers.add(Marker(markerId: const MarkerId("1"), position: latlng));
    lat = latlng.latitude;
    lang = latlng.longitude;
    update();
  }

  goToAddressDetails() {
    Get.toNamed(AppRoutes.addressdetails,
        arguments: {"lat": lat.toString(), "lang": lang.toString()});
  }

  @override
  void onInit() {
    getmycurentlocation();
    completcontroller == Completer<GoogleMapController>();
    super.onInit();
  }
}
