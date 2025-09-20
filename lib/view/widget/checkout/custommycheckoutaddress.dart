import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomMyCheckOutAddress extends StatelessWidget {
  // final void Function()? onTap;
  final String firstAddress;
  final String seAddress;
  final bool isactive;

  const CustomMyCheckOutAddress(
      {super.key,
      // required this.onTap,
      required this.firstAddress,
      required this.seAddress,
      required this.isactive});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        height: 110,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: Card(
          color: isactive == true ? AppColor.red : AppColor.white,
          child: ListTile(
            title: Text(
              firstAddress,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo",
                  color: isactive == true ? Colors.black : null),
            ),
            subtitle: Text(
              seAddress,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Cairo",
                  color: isactive == true ? Colors.black : null),
            ),
          ),
        ),
      ),
    );
  }
}
