import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomButtonLanguage extends StatelessWidget {
  final String textbutton;
  final void Function()? onPressed;
  const CustomButtonLanguage(
      {super.key, required this.textbutton, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 100),
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPressed,
        color: AppColor.primaryColor,
        textColor: Colors.white,
        child: Text(
          textbutton,
          style: const TextStyle(
              fontFamily: "sans", fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),
    );
  }
}
