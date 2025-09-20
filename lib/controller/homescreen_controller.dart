import 'package:ecommercecourcekh/view/notification.dart';
import 'package:ecommercecourcekh/view/screen/home.dart';
import 'package:ecommercecourcekh/view/screen/offers.dart';
import 'package:ecommercecourcekh/view/screen/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomescreenController extends GetxController {
  changepages(int i);
}

class HomescreenControllerImp extends HomescreenController {
  int cureentpage = 0;

  List<Widget> listpages = [
    const HomePage(),
    const NotificationPage(),
    const OffersViewPage(),
    const SettingsPage(),
  ];

  List pagesName = [
    {"title": "Home".tr, "icon": Icons.home},
    {"title": "Notification".tr, "icon": Icons.notifications},
    {"title": "Offers".tr, "icon": Icons.favorite_border_outlined},
    {"title": "Settings".tr, "icon": Icons.settings},
  ];

  @override
  changepages(int i) {
    cureentpage = i;
    update();
  }
}
// "Home", "Settings", "Profile", "Favoret"
