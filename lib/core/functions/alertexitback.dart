import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> alertExite(BuildContext context) {
  Get.defaultDialog(
      title: "Hello Dear",
      middleText: "-Would You Like To Exit ?",
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      middleTextStyle:
          const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
      actions: [
        MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: () {
            Get.back();
          },
          child: const Text(
            "Cancle",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        MaterialButton(
          color: Colors.blue,
          textColor: Colors.white,
          onPressed: () {
            exit(0);
          },
          child: const Text(
            "Confirm",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        )
      ]);
  return Future.value(true);
}
