import 'package:ecommercecourcekh/controller/address_controllerr.dart/addaddress_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddAddress extends StatelessWidget {
  const AddAddress({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddADDressController());
    return Scaffold(
        appBar: AppBar(
          title: Text('Add Address'.tr),
        ),
        body: Container(
            child: GetBuilder<AddADDressController>(
                builder: (controllerpage) => Handlingdataview(
                      statusRequest: controllerpage.statusRequest,
                      widget: Stack(
                        alignment: Alignment.center,
                        children: [
                          Column(
                            children: [
                              if (controllerpage.getposition != null)
                                Expanded(
                                  child: GoogleMap(
                                    markers: controllerpage.markers.toSet(),
                                    onTap: (latlang) {
                                      controllerpage.getYourPosition(latlang);
                                    },
                                    mapType: MapType.normal,
                                    initialCameraPosition:
                                        controllerpage.getposition!,
                                    onMapCreated:
                                        (GoogleMapController controller) {
                                      controllerpage.completcontroller
                                          ?.complete(controller);
                                    },
                                  ),
                                )
                            ],
                          ),
                          Positioned(
                            top: 725,
                            left: 125,
                            child: MaterialButton(
                              color: AppColor.primaryColor,
                              onPressed: () {
                                controllerpage.goToAddressDetails();
                              },
                              child: Text(
                                "Choose Location".tr,
                                style: const TextStyle(
                                    color: AppColor.black,
                                    fontFamily: "sans",
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          )
                        ],
                      ),
                    ))));
  }
}
