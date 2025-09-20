import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:flutter/material.dart';

class CustomLogoauth extends StatelessWidget {
  const CustomLogoauth({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 25),
      child: SizedBox(
        height: 270,
        width: 320,
        child: ClipOval(
          child: Image.asset(
            Appimages.cartlogo,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
