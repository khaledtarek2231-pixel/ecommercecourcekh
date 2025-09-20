import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class Custombodytextauth extends StatelessWidget {
  final String body;
  const Custombodytextauth({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Text(
        body.tr,
        style: Theme.of(context).textTheme.bodyLarge,
        textAlign: TextAlign.center,
      ),
    );
  }
}
