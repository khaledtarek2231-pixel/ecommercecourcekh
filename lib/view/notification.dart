import 'package:ecommercecourcekh/controller/notification_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/core/locallization/changelocal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NotificationController());
    Get.put(LocalController());
    return Scaffold(
        appBar: AppBar(
          title: Text('Notification'.tr),
        ),
        body: GetBuilder<NotificationController>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: ListView(
                      children: [
                        ...List.generate(
                            controller.data.length,
                            (index) => Stack(
                                  children: [
                                    SizedBox(
                                      height: 120,
                                      child: Card(
                                        child: ListTile(
                                          title: Container(
                                            margin: const EdgeInsets.only(
                                              top: 20,
                                            ),
                                            child: Text(
                                              "${transleatDataBase(controller.data[index]['notification_titleAr'], controller.data[index]['notification_title'])}",
                                              style: const TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          subtitle: Container(
                                            margin:
                                                const EdgeInsets.only(top: 10),
                                            child: Text(
                                              "${transleatDataBase(controller.data[index]['notification_bodyAr'], controller.data[index]['notification_body'])}",
                                              style: const TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 100,
                                    ),
                                    Positioned(
                                      top: controller
                                                  .myServices.sharedPreferences
                                                  .getString("lang") ==
                                              "en"
                                          ? 10
                                          : 6,
                                      right: controller
                                                  .myServices.sharedPreferences
                                                  .getString("lang") ==
                                              "en"
                                          ? 20
                                          : 14,
                                      child: Text(
                                        Jiffy.parse(controller.data[index]
                                                ['notification_datetime'])
                                            .fromNow(),
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.black,
                                          fontFamily: "snan",
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                        top: controller.myServices
                                                    .sharedPreferences
                                                    .getString("lang") ==
                                                "en"
                                            ? 50
                                            : 25,
                                        // left: controller.myServices
                                        //             .sharedPreferences
                                        //             .getString("lang") ==
                                        //         "en"
                                        //     ? 10
                                        //     : 10,
                                        right: controller.myServices
                                                    .sharedPreferences
                                                    .getString("lang") ==
                                                "en"
                                            ? 0
                                            : 330,
                                        child: IconButton(
                                          onPressed: () {},
                                          icon: const Icon(
                                            size: 35.3,
                                            Icons.check_box,
                                            color: AppColor.primaryColor,
                                          ),
                                        ))
                                  ],
                                )),
                      ],
                    ),
                  ),
                )));
  }
}
