import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomButtomGe extends StatelessWidget {
  final void Function()? onPressed;
  final String placeOrder;
  final color;
  const CustomButtomGe(
      {super.key,
      required this.onPressed,
      required this.placeOrder,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 45,
      color: color,
      onPressed: onPressed,
      child: Text(
        placeOrder,
        style: const TextStyle(
          color: AppColor.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
