import 'package:ecommercecourcekh/controller/cart_data_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/view/widget/cart/custom_buttom_app.dart';
import 'package:ecommercecourcekh/view/widget/cart/custom_card_cart.dart';
import 'package:ecommercecourcekh/view/widget/cart/custom_line_cart.dart';
import 'package:ecommercecourcekh/view/widget/cart/custom_totale-price.dart';
import 'package:ecommercecourcekh/view/widget/general/custombutton.dart';
import 'package:ecommercecourcekh/view/widget/general/customtextformcoupon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    CartDataController cartDataController = Get.put(CartDataController());
    return Scaffold(
        bottomNavigationBar: GetBuilder<CartDataController>(
          builder: (controller) => Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                border: Border.all(width: 2, color: AppColor.primaryColortwo)),
            padding: const EdgeInsets.all(5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GetBuilder<CartDataController>(
                    builder: (couponnameController) => couponnameController
                                .couponName ==
                            null
                        ? Row(
                            children: [
                              Expanded(
                                  flex: 2,
                                  child: CustomtextformCoupon(
                                      hintText: "Coupon Code..".tr,
                                      couponcontroller:
                                          controller.couponcontroller!,
                                      isNumber: true)),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                  flex: 1,
                                  child: CustomButton(
                                      text: "Apply".tr,
                                      onPressed: () {
                                        controller.getCouponDisscount();
                                      }))
                            ],
                          )
                        : Text(
                            "Coupon Name : ${couponnameController.couponName}",
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold))),
                CustomButtomNavgation(
                  price: "${cartDataController.periceorder}",
                  disscount: "${controller.couponDisscount}%",
                  shooping: "10\$",
                  totalprice: "${cartDataController.getDisscountAfter()}",
                ),
                CustomButtomApp(
                    onPressed: () {
                      controller.checkoutorders();
                    },
                    placeOrder: "Place Order".tr),
              ],
            ),
          ),
        ),
        appBar: AppBar(
          title: Text("My Cart".tr),
        ),
        body: GetBuilder<CartDataController>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                      padding: const EdgeInsets.all(7),
                      child: ListView(
                        children: [
                          Column(
                            children: [
                              CustomLineCart(
                                text: "itemscountt".tr,
                                texts: "  ${cartDataController.itemscountt}",
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              ...List.generate(
                                  cartDataController.data.length,
                                  (index) => CustomCardCart(
                                      onadd: () async {
                                        await cartDataController.addCart(
                                            "${cartDataController.data[index].itemsId}",
                                            "${cartDataController.data[index].itemsPrice}");
                                        cartDataController.refreshdata();
                                      },
                                      ondelete: () async {
                                        await cartDataController.deleteCart(
                                            "${cartDataController.data[index].itemsId}");
                                        cartDataController.refreshdata();
                                      },
                                      iamgename:
                                          "${cartDataController.data[index].itemsImage}",
                                      itemsname: transleatDataBase(
                                        "${cartDataController.data[index].itemsNameAr}",
                                        "${cartDataController.data[index].itemsName}",
                                      ),
                                      price:
                                          "${cartDataController.data[index].totalitemsprice}",
                                      count:
                                          "${cartDataController.data[index].countitems}")),
                              const SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                        ],
                      )),
                )));
  }
}
