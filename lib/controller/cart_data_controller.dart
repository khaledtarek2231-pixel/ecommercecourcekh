import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/cart.dart';
import 'package:ecommercecourcekh/data/model/cartmodel.dart';
import 'package:ecommercecourcekh/data/model/couponmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartDataController extends GetxController {
  CouponModel? couponModel;
  TextEditingController? couponcontroller;
  late StatusRequest statusRequest;
  List<CartModel> data = [];
  int itemscountt = 0;
  double periceorder = 0.0;
  int? couponDisscount = 0;
  String? couponName;
  String? couponid;
  MyServices myServices = Get.find();
  CartData cartData = CartData(Get.find());

  checkoutorders() {
    if (data.isEmpty) {
      Get.snackbar("Hello".tr, "Please Try To Add Items In Your Cart".tr);
    } else {
      Get.toNamed(AppRoutes.checkOut, arguments: {
        "couponid": couponid ?? "0",
        "periceorder": periceorder.toString(),
        "couponDisscount": couponDisscount.toString(),
      });
    }
  }

  addCart(String itemsid, String cartitemsprice) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.addcart(
        myServices.sharedPreferences.getString("id")!, itemsid, cartitemsprice);
    print(
        "==========================================LodaController $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "Message For You".tr,
            messageText: Text("-This Item has been Added To Your Cart".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  deleteCart(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.deleteFromCart(
        myServices.sharedPreferences.getString("id")!, itemsid);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Get.rawSnackbar(
            title: "Message For You".tr,
            messageText: Text("-This Item has been Deleted From Your Cart".tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  view() async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await cartData.viewCart(myServices.sharedPreferences.getString("id")!);
    print(
        "========================================Kh==Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        if (response['datacart']['status'] == 'success') {
          List dataresponse = response['datacart']['data'];
          Map responepriceandcountitems = response['pricecountitems'];
          data.clear();
          data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));
          periceorder =
              double.parse(responepriceandcountitems['totalprice'].toString());

          itemscountt = int.parse(
              responepriceandcountitems['totalcountitems'].toString());
        }
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  resetdata() {
    itemscountt = 0;
    periceorder = 0.0;
    data.clear();
  }

  refreshdata() {
    resetdata();
    view();
  }

  getCouponDisscount() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.coupon(couponcontroller!.text);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        Map<String, dynamic> dissCoupon = response['data'];
        couponModel = CouponModel.fromJson(dissCoupon);
        couponDisscount = int.parse(couponModel!.couponDisscount.toString());
        couponName = couponModel!.couponName;
        couponid = couponModel!.couponId.toString();
      } else {
        // AwesomeDialog(
        //   context: context,
        //   dialogType: DialogType.info,
        //   animType: AnimType.rightSlide,
        //   title: 'Dialog Title',
        //   desc: 'Dialog description here.............',
        //   btnCancelOnPress: () {},
        //   btnOkOnPress: () {},
        // ).show();

        couponDisscount = 0;
        couponName = null;
        couponid = null;
        Get.snackbar("Hello".tr, "Your CouponName Not Correct".tr);
      }
    }
    update();
  }

  getDisscountAfter() {
    return (periceorder - periceorder * couponDisscount! / 100);
  }

  @override
  void onInit() {
    couponcontroller = TextEditingController();
    view();
    super.onInit();
  }
}
