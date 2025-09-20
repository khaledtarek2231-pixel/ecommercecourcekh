import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomCardPayment extends StatelessWidget {
  final void Function()? onTap;
  final String text;
  final bool active;
  const CustomCardPayment({
    super.key,
    required this.onTap,
    required this.text,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: active == true ? AppColor.red : AppColor.primaryColortwo),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
              color: AppColor.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
              fontFamily: "Cairo"),
        ),
      ),
    );
  }
}
