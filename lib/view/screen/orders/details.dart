import 'package:ecommercecourcekh/controller/orders/detials_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DetailsPendingOrders extends StatelessWidget {
  final OrdersModel? ordersModel;

  const DetailsPendingOrders({super.key, this.ordersModel});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersDetailsPending());
    return Scaffold(
        appBar: AppBar(
          title: Text('Orders Details'.tr),
        ),
        body: GetBuilder<OrdersDetailsPending>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                    child: ListView(
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 20,
                            ),
                            child: Table(
                              children: [
                                TableRow(children: [
                                  Text(
                                    "Item".tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColor),
                                  ),
                                  Text(
                                    "QYT".tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColor),
                                  ),
                                  Text(
                                    "Price".tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColor),
                                  )
                                ]),
                                ...List.generate(
                                    controller.data.length,
                                    (index) => TableRow(children: [
                                          Text(
                                            transleatDataBase(
                                              "${controller.data[index].itemsNameAr}",
                                              "${controller.data[index].itemsName}",
                                            ),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "${controller.data[index].countitems}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "sans"),
                                          ),
                                          Text(
                                            "${controller.data[index].cartitemsprice}\$",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "sans"),
                                          )
                                        ]))
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10, bottom: 10),
                            child: Column(
                              children: [
                                if (controller.ordersModel.ordersPrice! >
                                    controller.ordersModel.orderTotalprice!)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "${controller.ordersModel.ordersPrice}\$",
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          decoration:
                                              TextDecoration.lineThrough,
                                          decorationThickness: 3.43,
                                          decorationColor: AppColor.red,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.black,
                                        ),
                                      ),
                                      const Text(
                                        " Total Price befor discount : ",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          decoration:
                                              TextDecoration.lineThrough,
                                          decorationThickness: 3.43,
                                          decorationColor: AppColor.red,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                if (controller
                                        .ordersModel.ordersDeliveryprice ==
                                    10)
                                  Text(
                                    "included Delivery".tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontFamily: "sans",
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.black),
                                  ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Total Price : ".tr,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "sans",
                                          color: AppColor.redtwo),
                                    ),
                                    Text(
                                      "${controller.ordersModel.orderTotalprice}\$",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "sans",
                                          color: AppColor.redtwo),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        controller.ordersModel.ordersType == 0 &&
                                controller.ordersModel.addressId != null
                            ? Column(
                                children: [
                                  Text(
                                    "Address".tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColortwo),
                                  ),
                                  Card(
                                      child: ListTile(
                                    title: Text(
                                      "${controller.ordersModel.addressName}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(
                                      "${controller.ordersModel.addressStreet}",
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "sans"),
                                    ),
                                    trailing: Text(
                                      "${controller.ordersModel.addressCity}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Your Cureent Location".tr,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20.3,
                                      color: AppColor.primaryColor,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      height: 350,
                                      child: Card(
                                        margin: const EdgeInsets.all(2),
                                        child: GoogleMap(
                                          markers: controller.markers.toSet(),
                                          mapType: MapType.normal,
                                          initialCameraPosition:
                                              controller.getposition!,
                                          onMapCreated: (GoogleMapController
                                              ccontroller) {
                                            controller.completcontroller
                                                ?.complete(ccontroller);
                                          },
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            : Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 160),
                                child: Text(
                                  "You Have Deleted You Address".tr,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25.3,
                                    color: AppColor.primaryColor,
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),
                )));
  }
}
