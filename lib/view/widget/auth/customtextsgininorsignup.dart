import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class CustomtextSgininOrSginup extends StatelessWidget {
  final String text;
  final String textinkwell;
  final void Function() onTap;

  const CustomtextSgininOrSginup(
      {super.key,
      required this.text,
      required this.textinkwell,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text.tr,
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            textinkwell.tr,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColor.colorapp,
                fontSize: 18),
          ),
        )
      ],
    );
  }
}
