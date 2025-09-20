import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:flutter/material.dart';

class CustomLogoauthSginup extends StatelessWidget {
  const CustomLogoauthSginup({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 270,
        width: 350,
        child: ClipOval(
          child: Image.asset(
            Appimages.cartlogooo,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
