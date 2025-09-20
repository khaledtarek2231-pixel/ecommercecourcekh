import 'dart:convert';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

Set<Polyline> polylineSet = {};

List<LatLng> latlngList = [];

String apiKey = "AIzaSyCr2uPvXmaAU_wZXxO46yVdTNs_u73pwk0";

PolylinePoints polylinePoints = PolylinePoints(apiKey: apiKey);

Future<void> getPolyLinePoints(lat, lng, destlat, destlng) async {
  String url =
      "https://maps.googleapis.com/maps/api/directions/json?origin=$lat,$lng&destination=$destlat,$destlng&key=$apiKey";

  var response = await http.get(Uri.parse(url));
  var responsebody = jsonDecode(response.body);

  if (response.statusCode == 200 &&
      responsebody['routes'] != null &&
      responsebody['routes'].isNotEmpty) {
    var points = responsebody['routes'][0]['overview_polyline']['points'];

    List<PointLatLng> result = PolylinePoints.decodePolyline(points);

    polylineSet.clear();
    latlngList.clear();

    if (result.isNotEmpty) {
      for (var pointlatlnglist in result) {
        latlngList
            .add(LatLng(pointlatlnglist.latitude, pointlatlnglist.longitude));
      }

      Polyline polyline = Polyline(
          polylineId: PolylineId("route"),
          color: AppColor.blue,
          points: latlngList);

      polylineSet.add(polyline);
    }
  } else {
    "Failed to load polyline: ${responsebody['error_message'] ?? 'Unknown error'}";
  }
}

// Future<void> getPolyLinePoints(
//     double lat, double lng, double destlat, double destlng) async {
//   String url =
//       "https://maps.googleapis.com/maps/api/directions/json?origin=$lat,$lng&destination=$destlat,$destlng&key=$apiKey";

//   var response = await http.get(Uri.parse(url));
//   var responsebody = jsonDecode(response.body);

//   if (response.statusCode == 200 &&
//       responsebody['routes'] != null &&
//       responsebody['routes'].isNotEmpty) {
//     var point = responsebody['routes'][0]['overview_polyline']['points'];

//     List<PointLatLng> result = PolylinePoints.decodePolyline(point);

//     latlngList.clear();
//     polylineSet.clear();

//     if (result.isNotEmpty) {
//       for (var pointlatlng in result) {
//         latlngList.add(LatLng(pointlatlng.latitude, pointlatlng.longitude));
//       }

//       Polyline polyline = Polyline(
//         polylineId: PolylineId("route"),
//         color: AppColor.blue,
//         width: 4,
//         points: latlngList,
//       );
//       polylineSet.add(polyline);
//     }
//   } else {
//     print(
//         "Failed to load polyline: ${responsebody['error_message'] ?? 'Unknown error'}");
//   }
// }
