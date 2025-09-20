import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomtextformPaymentCard extends StatelessWidget {
  final String hintText;
  final String lable;
  final IconData iconData;
  final TextEditingController mycontroller;
  final String? Function(String?)? valid;
  final bool isNumber;
  final bool? obscureText;
  final void Function()? ontap;
  final List<TextInputFormatter>? inputFormatters; // أضف هذا في التعريف

  const CustomtextformPaymentCard(
      {super.key,
      this.obscureText,
      this.ontap,
      required this.hintText,
      required this.lable,
      required this.iconData,
      required this.mycontroller,
      required this.valid,
      required this.isNumber,
      required this.inputFormatters});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 25),
      child: TextFormField(
        obscureText: obscureText == null || obscureText == false ? false : true,
        keyboardType:
            isNumber == true ? TextInputType.phone : TextInputType.text,
        inputFormatters: inputFormatters,
        controller: mycontroller,
        validator: valid,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(fontSize: 14),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
            label: Container(
                margin: const EdgeInsets.symmetric(horizontal: 9),
                child: Text(
                  lable,
                  style: TextStyle(
                      fontSize: 19,
                      fontFamily: "sans",
                      fontWeight: FontWeight.bold),
                )),
            suffixIcon: InkWell(onTap: ontap, child: Icon(iconData)),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(30))),
      ),
    );
  }
}
