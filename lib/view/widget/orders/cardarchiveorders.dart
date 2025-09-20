import 'package:ecommercecourcekh/controller/orders/archiveorders_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:ecommercecourcekh/view/widget/rating_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class CardArchiveOrders extends GetView<ArchiveOrdersController> {
  final OrdersModel ordersModel;
  const CardArchiveOrders({super.key, required this.ordersModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4.5,
          children: [
            Row(
              children: [
                Text(
                  "${ordersModel.ordersId}",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  " <= Order Number".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  Jiffy.parse(ordersModel.ordersDatetime!).fromNow(),
                  style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColor.red),
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                Text(
                  "Order Address :".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  "${ordersModel.ordersAddress}",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Order Tyep :".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  "${controller.getorderType(ordersModel.ordersType.toString())}",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Order PaymentMethod :".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  "${controller.getpaymentMethod(ordersModel.ordersPaymentmethod.toString())}",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Order Price :".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  "${ordersModel.ordersPrice} ",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Order DeliveryPrice :".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  " ${ordersModel.ordersDeliveryprice}",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Order Status :".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  "${controller.getStatus(ordersModel.orderStatus.toString())} ",
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            const Divider(
              color: AppColor.black,
            ),
            Row(
              children: [
                Text(
                  "Total Price : ".tr,
                  style: const TextStyle(
                      fontFamily: "sans",
                      color: AppColor.red,
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "${ordersModel.orderTotalprice}",
                  style: const TextStyle(
                      fontFamily: "sans",
                      color: AppColor.red,
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                const Spacer(),
                Column(
                  children: [
                    MaterialButton(
                      minWidth: 120,
                      color: AppColor.primaryColor,
                      textColor: AppColor.white,
                      onPressed: () {
                        Get.toNamed(AppRoutes.detailsorder, arguments: {
                          "ordersmodel": ordersModel,
                        });
                      },
                      child: Text(
                        "Details".tr,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (ordersModel.ordersRate == 0 &&
                        ordersModel.ordersNote == "none")
                      MaterialButton(
                        minWidth: 120,
                        color: AppColor.primaryColor,
                        textColor: AppColor.white,
                        onPressed: () async {
                          ratingorder(context, ordersModel.ordersId.toString());
                        },
                        child: Text(
                          "Rating".tr,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
