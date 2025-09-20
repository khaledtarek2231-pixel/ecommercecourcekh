import 'package:ecommercecourcekh/controller/address_controllerr.dart/addressview_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/data/model/addressmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ViewAddress extends StatelessWidget {
  const ViewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddressviewController());
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.toNamed(AppRoutes.addaddress);
          },
          child: const Icon(
            Icons.add_location_alt,
          ),
        ),
        appBar: AppBar(
          title: Text('Address'.tr),
        ),
        body: GetBuilder<AddressviewController>(
            builder: (controller) => Handlingdataview(
                statusRequest: controller.statusRequest,
                widget: Container(
                  padding: const EdgeInsets.only(top: 8),
                  child: ListView.builder(
                    itemCount: controller.data.length,
                    itemBuilder: (context, i) {
                      return CardAddressView(
                        addressModel: controller.data[i],
                        ondelete: () {
                          controller
                              .deleteAddress(controller.data[i].addressId!);
                        },
                      );
                    },
                  ),
                ))));
  }
}

class CardAddressView extends StatelessWidget {
  final AddressModel addressModel;
  final Function()? ondelete;

  const CardAddressView(
      {super.key, required this.addressModel, required this.ondelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(5),
      child: Card(
        child: SizedBox(
          child: ListTile(
            title: Row(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "Location : ".tr,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColor.black),
                ),
                Text(
                  "${addressModel.addressName}",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColor.black),
                ),
              ],
            ),
            subtitle: Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Text(
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColor.black),
                      "City :".tr,
                    ),
                    Text(
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColor.black),
                      " ${addressModel.addressCity} ",
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Text(
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColor.black),
                      "Street :".tr,
                    ),
                    Text(
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColor.black),
                      " ${addressModel.addressStreet} ",
                    ),
                  ],
                ),
              ],
            ),
            trailing: const Icon(
              Icons.delete_outline_outlined,
              size: 35,
              color: AppColor.primaryColortwo,
            ),
            onTap: ondelete,
          ),
        ),
      ),
    );
  }
}
