import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomButtomApp extends StatelessWidget {
  final void Function()? onPressed;
  final String placeOrder;
  const CustomButtomApp(
      {super.key, required this.onPressed, required this.placeOrder});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 45,
      color: AppColor.primaryColortwo,
      onPressed: onPressed,
      child: Text(
        placeOrder,
        style: const TextStyle(
          color: AppColor.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
