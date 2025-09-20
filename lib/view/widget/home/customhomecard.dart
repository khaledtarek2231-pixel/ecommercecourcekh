import 'package:ecommercecourcekh/controller/home_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Customhomecard extends GetView<HomeControllerImp> {
  final String title;
  final String subtitle;
  const Customhomecard(
      {super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 18, horizontal: 5),
      child: Stack(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
                color: AppColor.redtwo,
                borderRadius: BorderRadius.circular(24)),
            alignment: Alignment.center,
            child: ListTile(
              title: Text(
                title,
                style: const TextStyle(
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              subtitle: Text(
                subtitle,
                style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: Colors.white),
              ),
            ),
          ),
          Positioned(
              top: -55,
              right: controller.lang == "en" ? -45 : null,
              left: controller.lang == "ar" ? -45 : null,
              child: Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                    color: AppColor.colorapp,
                    borderRadius: BorderRadius.circular(160)),
              ))
        ],
      ),
    );
  }
}
