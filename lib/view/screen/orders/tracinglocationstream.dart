import 'package:ecommercecourcekh/controller/orders/getMyCurLocationSte_Controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/functions/google_maps_polyline.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TracingOrderToGetLocation extends StatelessWidget {
  const TracingOrderToGetLocation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(TracingGetMyStreamLocationController());
    return Scaffold(
        appBar: AppBar(
          title: Text('Orders Tracing'.tr),
        ),
        body: GetBuilder<TracingGetMyStreamLocationController>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Column(
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          margin: const EdgeInsets.all(2),
                          child: Stack(
                            children: [
                              controller.getposition == null
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : GoogleMap(
                                      polylines: polylineSet,
                                      markers: controller.markers.toSet(),
                                      mapType: MapType.normal,
                                      initialCameraPosition:
                                          controller.getposition!,
                                      onMapCreated: (GoogleMapController
                                          googlemapcontroller) {
                                        controller.gmc = googlemapcontroller;
                                      },
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )));
  }
}
