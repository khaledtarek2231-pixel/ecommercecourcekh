import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/functions/handlingdatacont.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/remot/home.dart';
import 'package:ecommercecourcekh/data/datasource/remot/search.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../core/class/statuesrequest.dart';

abstract class HomeController extends MixSearchController {
  initiallData();
  getdata();
  gotolistitemscatego(List categories, int selectedcate, String categid);
}

class HomeControllerImp extends HomeController {
  @override
  late StatusRequest statusRequest;

  List categories = [];
  List items = [];
  List datasetting = [];
  String texttitle = "";
  String textsettingtitleAr = "";
  String textbody = "";
  String textsettingbodyAr = "";
  String deliverytime = "";
  String? lang;
  String? id;
  String? username;
  String? email;
  String? phone;
  String? userid;
  MyServices myServices = Get.find();
  HomeData homeData = HomeData(Get.find());

  @override
  initiallData() {
    lang = myServices.sharedPreferences.getString("lang");
    id = myServices.sharedPreferences.getString("id");
    username = myServices.sharedPreferences.getString("username");
  }

  @override
  void onInit() {
    search = TextEditingController();
    initiallData();
    getdata();
    super.onInit();
  }

  @override
  getdata() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await homeData.getdata();
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        categories.addAll(response['categories']['data']);
        items.addAll(response['items']['data']);
        datasetting.addAll(response['textsetting']['data']);
        texttitle = datasetting[0]['textsetting_title'];
        textsettingtitleAr = datasetting[0]['textsetting_titleAr'];
        textbody = datasetting[0]['textsetting_body'];
        textsettingbodyAr = datasetting[0]['textsetting_bodyAr'];
        deliverytime = datasetting[0]['textsetting_deliverytime'].toString();
        myServices.sharedPreferences.setString("deliverytime", deliverytime);
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  gotoItemsdetails(itemsmodel) {
    Get.toNamed(AppRoutes.itemsdetails, arguments: {"itemsmodel": itemsmodel});
  }

  gotoYouNotifications() {
    Get.toNamed(AppRoutes.notificationPage);
  }

  gotoMyFavoret() {
    Get.toNamed(AppRoutes.myfavorite);
  }

  @override
  gotolistitemscatego(categories, selectedcate, categid) {
    Get.toNamed(AppRoutes.items, arguments: {
      "categories": categories,
      "selectedcate": selectedcate,
      "cateid": categid
    });
  }
}

// ==================================================================================================================================================================================================================

class MixSearchController extends GetxController {
  late StatusRequest statusRequest;
  SearchItemsData searchItemsData = SearchItemsData(Get.find());
  List<ItemsModel> searchitems = [];
  TextEditingController search = TextEditingController();
  bool isSearch = false;

  oncheck(val) {
    if (val == "") {
      isSearch = false;
      statusRequest = StatusRequest.none;
    }
    update();
  }

  onPressSearch() {
    isSearch = true;
    searchDataItems();
    update();
  }

  searchDataItems() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await searchItemsData.getdata(search.text);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      searchitems.clear();
      if (response['status'] == "success") {
        List responseData = response['data'];
        searchitems.addAll(responseData.map((e) => ItemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }
}
