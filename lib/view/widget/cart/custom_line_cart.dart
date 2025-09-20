import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomLineCart extends StatelessWidget {
  final String text;
  final String texts;
  const CustomLineCart({super.key, required this.text, required this.texts});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25,
      width: 370,
      decoration: BoxDecoration(
          color: AppColor.primaryColortwo,
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(
                fontFamily: "sans",
                color: AppColor.white,
                fontSize: 18,
                fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          Text(
            texts,
            style: const TextStyle(
                fontFamily: "sans",
                color: AppColor.white,
                fontSize: 20,
                fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
