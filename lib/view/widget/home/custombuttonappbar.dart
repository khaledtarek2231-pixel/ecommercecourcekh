import 'package:flutter/material.dart';

class Custombuttonappbar extends StatelessWidget {
  final void Function()? onPressed;
  final String texttitle;
  final IconData iconData;
  final bool? acttiv;

  const Custombuttonappbar({
    super.key,
    required this.texttitle,
    required this.onPressed,
    required this.iconData,
    required this.acttiv,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            iconData,
            color: acttiv == true ? Colors.red[700] : Colors.black,
            fontWeight: FontWeight.bold,
            size: 30,
          ),
          const SizedBox(
            height: 2,
          ),
          Text(texttitle,
              style: TextStyle(
                  color: acttiv == true ? Colors.red[700] : Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 17)),
        ],
      ),
    );
  }
}
