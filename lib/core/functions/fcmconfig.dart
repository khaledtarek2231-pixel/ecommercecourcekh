import 'package:ecommercecourcekh/controller/orders/pendingorder_controller.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';

requestPermitoin() async {
  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
}

fcmconfig() async {
  FirebaseMessaging.onMessage.listen((remotemessage) {
    print(
        "=============================Firebase Notifcation====================================");
    if (remotemessage.notification != null) {
      String? title = remotemessage.notification!.title;
      String? body = remotemessage.notification!.body;
      if (title != null && body != null) {
        FlutterRingtonePlayer().playNotification();
        Get.snackbar(title, body);
      }
    }
    print(
        "=============================Firebase Notifcation====================================");
    refreshNotefData(remotemessage.data);
  });
}

refreshNotefData(data) {
  print(
      "================================ Page ID ========================================");
  print(data['page_id']);
  print(
      "================================ Page Name ========================================");
  print(data['page_name']);
  print(
      "================================ Current Route ========================================");
  print(Get.currentRoute);
  if (Get.currentRoute == "/pendingorders" && data['page_name'] == "pagename") {
    PendingOrdersController pendingOrdersController = Get.find();
    pendingOrdersController.refreshPendingOrdersData();
  }
}
