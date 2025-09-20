import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/controller/checkout_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/class/inputexpirtiondate.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/validinput.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:ecommercecourcekh/view/widget/checkout/customcardimage.dart';
import 'package:ecommercecourcekh/view/widget/checkout/customcardpayment.dart';
import 'package:ecommercecourcekh/view/widget/checkout/custommycheckoutaddress.dart';
import 'package:ecommercecourcekh/view/widget/paymentcard/custompaymentcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CheckOutPage extends GetView<CheckoutController> {
  const CheckOutPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CheckoutController());
    return Scaffold(
        appBar: AppBar(
          title: Text('Check Out'.tr),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: MaterialButton(
            height: 50,
            color: AppColor.redtwo,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            textColor: AppColor.white,
            onPressed: () {
              controller.checkoutOrderss();
            },
            child: Text(
              "Go Ahead".tr,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo"),
            ),
          ),
        ),
        body: GetBuilder<CheckoutController>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.all(10),
                    child: ListView(
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          "Select Your Payment Method".tr,
                          style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Cairo"),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        CustomCardPayment(
                          onTap: () {
                            controller.getMyPaymentMethod("0"); // 0 => Cash
                          },
                          text: "Cash".tr,
                          active:
                              controller.paymentMethod == "0" ? true : false,
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        CustomCardPayment(
                          onTap: () {
                            controller.getMyPaymentMethod("1"); // 1 => Card
                          },
                          text: "Payment Card".tr,
                          active:
                              controller.paymentMethod == "1" ? true : false,
                        ),
                        const SizedBox(height: 15),
                        (controller.paymentMethod == "1")
                            ? Column(
                                children: [
                                  Text(
                                    "Add Your Payment Details >>..".tr,
                                    style: const TextStyle(
                                        color: AppColor.black,
                                        fontSize: 20,
                                        fontFamily: "sans",
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(30),
                                    child: CachedNetworkImage(
                                      imageUrl: AppLink.paymentcard,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  CustomtextformPaymentCard(
                                    isNumber: false,
                                    valid: (val) {
                                      return validinput(
                                          val!, 10, 35, "Card Name");
                                    },
                                    mycontroller: controller.cardName,
                                    hintText: "Enter Your Card Name".tr,
                                    lable: "Name".tr,
                                    iconData: Icons.credit_card,
                                    inputFormatters: [],
                                  ),
                                  CustomtextformPaymentCard(
                                    isNumber: true,
                                    valid: (val) {
                                      return validinput(
                                          val!, 10, 35, "Card Number");
                                    },
                                    mycontroller: controller.cardNumber,
                                    hintText: "Enter Your Card Number".tr,
                                    lable: "Number".tr,
                                    iconData: Icons.numbers_outlined,
                                    inputFormatters: [],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CustomtextformPaymentCard(
                                          isNumber: true,
                                          valid: (val) {
                                            return validinput(
                                                val!, 4, 7, "Expiry Date");
                                          },
                                          mycontroller: controller.exDate,
                                          hintText: "MM/YY".tr,
                                          lable: "Expiry Date".tr,
                                          iconData: Icons.date_range,
                                          inputFormatters: [
                                            ExpiryDateFormatter()
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: CustomtextformPaymentCard(
                                          isNumber: true,
                                          valid: (val) {
                                            return validinput(
                                                val!, 3, 3, "CVV");
                                          },
                                          mycontroller: controller.cvCode,
                                          hintText: "CVV Card".tr,
                                          lable: "CVV".tr,
                                          iconData: Icons.lock,
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(3),
                                            FilteringTextInputFormatter
                                                .digitsOnly
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: 300,
                                    height: 40,
                                    child: MaterialButton(
                                      color: AppColor.blue,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      textColor: AppColor.white,
                                      onPressed: () {},
                                      child: Text(
                                        "Pay Now".tr,
                                        style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Cairo"),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                ],
                              )
                            : const SizedBox(height: 10),
                        Text(
                          "Please Select Your Delivery Method".tr,
                          style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Cairo"),
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              CustomCardImage(
                                  onTap: () {
                                    controller.getMyDeliveryMethod("0");
                                    // delivery => 0
                                  },
                                  image: Appimages.delivery,
                                  active: controller.deliveryMethod == "0"
                                      ? true
                                      : false,
                                  text: "Delivery".tr),
                              const SizedBox(
                                width: 10,
                              ),
                              CustomCardImage(
                                  onTap: () {
                                    controller.getMyDeliveryMethod("1");
                                    // drive-Th => 1
                                  },
                                  image: Appimages.driveTh,
                                  active: controller.deliveryMethod == "1"
                                      ? true
                                      : false,
                                  text: "Drive-Th".tr),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),

                        if (controller.deliveryMethod == "0")
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (controller.dataAddress.isNotEmpty)
                                Text(
                                  "Delivery Address".tr,
                                  style: const TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Cairo"),
                                ),
                              if (controller.dataAddress.isEmpty)
                                InkWell(
                                  onTap: () {
                                    Get.toNamed(AppRoutes.addaddress);
                                  },
                                  child: Center(
                                    child: Text(
                                      "if you don't have Address \n Click Here>>"
                                          .tr,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 10),
                              ...List.generate(
                                controller.dataAddress.length,
                                (i) => InkWell(
                                  onTap: () {
                                    controller.getMyAddressLocation(controller
                                        .dataAddress[i].addressId
                                        .toString());
                                  },
                                  child: CustomMyCheckOutAddress(
                                      firstAddress:
                                          "-${controller.dataAddress[i].addressName}",
                                      seAddress:
                                          "-${controller.dataAddress[i].addressCity} ${controller.dataAddress[i].addressStreet}",
                                      isactive: controller.addressid ==
                                              controller
                                                  .dataAddress[i].addressId
                                                  .toString()
                                          ? true
                                          : false),
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                            ],
                          ),

                        // : const Center(
                        //     heightFactor: 6.3,
                        //     child: Text(
                        //       "We'll See You At The Shop",
                        //       style: TextStyle(
                        //         color: AppColor.primaryColortwo,
                        //         fontSize: 25,
                        //         fontFamily: "Cairo",
                        //         fontWeight: FontWeight.bold,
                        //       ),
                        //     ),
                        //   ),
                      ],
                    ),
                  ),
                )));
  }
}
