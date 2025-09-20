import 'package:flutter/material.dart';

class CustomtextformCoupon extends StatelessWidget {
  final String hintText;
  final TextEditingController couponcontroller;
  // final String? Function(String?)? valid;
  final bool isNumber;
  final bool? obscureText;
  final void Function()? ontap;

  const CustomtextformCoupon(
      {super.key,
      this.obscureText,
      this.ontap,
      required this.hintText,
      required this.couponcontroller,
      // required this.valid,
      required this.isNumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 1, top: 5),
      child: TextFormField(
        obscureText: obscureText == null || obscureText == false ? false : true,
        keyboardType:
            isNumber == true ? TextInputType.phone : TextInputType.text,
        controller: couponcontroller,

        // validator: valid,
        decoration: InputDecoration(
            isDense: true,
            hintText: hintText,
            hintStyle: const TextStyle(
              fontSize: 18,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(20))),
      ),
    );
  }
}
