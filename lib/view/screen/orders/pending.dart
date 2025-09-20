import 'package:ecommercecourcekh/controller/orders/pendingorder_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/view/widget/orders/cardpendingorders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PendingOrders extends StatelessWidget {
  const PendingOrders({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PendingOrdersController());
    return Scaffold(
      appBar: AppBar(
        title: Text('Pending Orders'.tr),
      ),
      body: Container(
          // padding: const EdgeInsets.all(1),
          margin: const EdgeInsets.all(5),
          child: GetBuilder<PendingOrdersController>(
              builder: (controller) => Handlingdataview(
                    statusRequest: controller.statusRequest,
                    widget: ListView.builder(
                        itemCount: controller.data.length,
                        itemBuilder: (context, index) => CardPendingOrder(
                            ordersModel: controller.data[index])),
                  ))),
    );
  }
}
