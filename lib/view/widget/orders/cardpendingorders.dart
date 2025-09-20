import 'package:ecommercecourcekh/controller/orders/pendingorder_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class CardPendingOrder extends GetView<PendingOrdersController> {
  final OrdersModel ordersModel;
  const CardPendingOrder({super.key, required this.ordersModel});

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
                  transleatDataBase(
                      "${controller.getStatusar(ordersModel.orderStatus.toString())} ",
                      "${controller.getStatusen(ordersModel.orderStatus.toString())} "),
                  style: const TextStyle(
                      fontFamily: "sans",
                      fontSize: 16,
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
                Column(
                  children: [
                    // ordersModel.addressId != null
                    //     ?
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
                                fontFamily: "sans",
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    )
                    // : Container(
                    //     child: const Center(
                    //       child: Text(
                    //         "Address Deleted",
                    //         style: TextStyle(
                    //             fontWeight: FontWeight.bold,
                    //             fontSize: 18,
                    //             color: AppColor.red),
                    //       ),
                    //     ),
                    //   ),
                    ,
                    if (ordersModel.orderStatus == 0)
                      MaterialButton(
                          color: AppColor.primaryColor,
                          textColor: AppColor.white,
                          onPressed: () {
                            controller
                                .deleteOrder(ordersModel.ordersId.toString());
                          },
                          child: Row(
                            children: [
                              Text(
                                "Delete ".tr,
                                style: const TextStyle(
                                    fontFamily: "sans",
                                    color: AppColor.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                              const Icon(
                                Icons.delete_outline_rounded,
                                color: AppColor.white,
                              )
                            ],
                          )),
                    if (ordersModel.orderStatus == 3 &&
                        ordersModel.ordersType == 0)
                      MaterialButton(
                          color: AppColor.primaryColor,
                          textColor: AppColor.white,
                          onPressed: () {
                            Get.toNamed(AppRoutes.tracingOrderToGetLocation,
                                arguments: {"ordersmodel": ordersModel});
                          },
                          child: Row(
                            children: [
                              Text(
                                "Tracking ".tr,
                                style: const TextStyle(
                                    fontFamily: "sans",
                                    color: AppColor.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                              const Icon(
                                Icons.track_changes,
                                color: AppColor.white,
                              )
                            ],
                          )),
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
