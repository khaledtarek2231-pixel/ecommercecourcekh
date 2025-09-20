import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class Customtexttitle extends StatelessWidget {
  final String texttitle;
  const Customtexttitle({super.key, required this.texttitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 10, bottom: 15),
      child: Text(
        texttitle.tr,
        style: const TextStyle(
          color: Colors.red,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
