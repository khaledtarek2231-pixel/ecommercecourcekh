import 'package:ecommercecourcekh/controller/address_controllerr.dart/addressdetails_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/functions/validinput.dart';
import 'package:ecommercecourcekh/view/widget/general/custombutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widget/general/customtextformfild.dart';

class AddAddressDetails extends StatelessWidget {
  const AddAddressDetails({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddressDetailsController());
    return Scaffold(
        appBar: AppBar(
          title: Text('Add Address Details'.tr),
        ),
        body: Container(
            margin: const EdgeInsets.only(top: 30, left: 10, right: 10),
            child: GetBuilder<AddressDetailsController>(
                builder: (controller) => Handlingdataview(
                      statusRequest: controller.statusRequest,
                      widget: Form(
                        key: controller.formstate,
                        child: ListView(
                          children: [
                            Customtextform(
                                valid: (val) {
                                  return validinput(val!, 3, 10, "Name");
                                },
                                hintText: "Name".tr,
                                lable: "Name".tr,
                                iconData: Icons.person,
                                mycontroller: controller.name,
                                isNumber: false),
                            Customtextform(
                                hintText: "City".tr,
                                lable: "City".tr,
                                valid: (val) {
                                  return validinput(val!, 3, 10, "City");
                                },
                                iconData: Icons.location_city,
                                mycontroller: controller.city,
                                isNumber: false),
                            Customtextform(
                                valid: (val) {
                                  return validinput(val!, 3, 30, "Street");
                                },
                                hintText: "Street".tr,
                                lable: "Street".tr,
                                iconData: Icons.streetview,
                                mycontroller: controller.street,
                                isNumber: false),
                            Column(
                              children: [
                                CustomButton(
                                    text: "Done".tr,
                                    onPressed: () {
                                      controller.addAddress();
                                    }),
                              ],
                            )
                          ],
                        ),
                      ),
                    ))));
  }
}
