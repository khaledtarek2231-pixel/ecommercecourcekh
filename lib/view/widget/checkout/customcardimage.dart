import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomCardImage extends StatelessWidget {
  final void Function()? onTap;
  final String image;
  final String text;
  final bool active;

  const CustomCardImage(
      {super.key,
      required this.onTap,
      required this.image,
      required this.text,
      required this.active});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 25),
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 20),
        decoration: BoxDecoration(
            // color: AppColor.primaryColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                width: active == true ? 7 : 3,
                color:
                    active == true ? AppColor.red : AppColor.primaryColortwo)),
        child: Column(
          children: [
            Image.asset(
              image,
              width: 100,
              height: 70,
            ),
            Text(
              text,
              style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo",
                  color: AppColor.black),
            )
          ],
        ),
      ),
    );
  }
}
