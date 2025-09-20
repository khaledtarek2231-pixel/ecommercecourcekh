import 'package:ecommercecourcekh/controller/Itemsdetails_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/view/widget/itemsdetails/itemsdetailsbuttoncount.dart';
import 'package:ecommercecourcekh/view/widget/itemsdetails/itemsdetailscolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/itemsdetails/toppageitemdetails.dart';

class Itemsdetails extends StatelessWidget {
  const Itemsdetails({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ItemsdetailsControllerImp());

    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back)),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 25, left: 10, right: 10),
          child: MaterialButton(
            height: 50,
            color: Colors.red[200],
            onPressed: () {
              Get.toNamed(AppRoutes.cart);
            },
            child: Text(
              "Go To Curt".tr,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: GetBuilder<ItemsdetailsControllerImp>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                    padding: const EdgeInsets.all(5),
                    child: ListView(
                      children: [
                        const TopPageItemDetails(),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  transleatDataBase(
                                      controller.itemsmodel.itemsNameAr,
                                      controller.itemsmodel.itemsName),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge),
                              const SizedBox(
                                height: 20,
                              ),
                              ItemsDetailsButton(
                                  onadd: () async {
                                    await controller.addCart(
                                        "${controller.itemsmodel.itemsId}",
                                        "${controller.itemsmodel.itemsPrice}");
                                    controller.refreshdata();
                                  },
                                  onremove: () async {
                                    await controller.deleteCart(
                                        "${controller.itemsmodel.itemsId}");
                                    controller.refreshdata();
                                  },
                                  count:
                                      "${controller.cartmodel?.cartItemsid ?? controller.itemscount}",
                                  price: "${controller.totalprice}"),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                  transleatDataBase(
                                      controller.itemsmodel.itemsDescAr,
                                      controller.itemsmodel.itemsDesc),
                                  style:
                                      Theme.of(context).textTheme.headlineSmall)
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(left: 15, bottom: 5),
                          child: Text(
                            "Colors".tr,
                            style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.red[400]),
                          ),
                        ),
                        const ItemsDetailsColor(),
                      ],
                    ),
                  ),
                )));
  }
}
