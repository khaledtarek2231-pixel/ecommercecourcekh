import 'package:flutter/material.dart';

class ItemsDetailsButton extends StatelessWidget {
  final void Function()? onadd;
  final void Function()? onremove;
  final String count;
  final String price;
  const ItemsDetailsButton(
      {super.key,
      required this.onadd,
      required this.onremove,
      required this.count,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.add,
              ),
              onPressed: onadd,
            ),
            Container(
                alignment: Alignment.topCenter,
                height: 30,
                width: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.black,
                    )),
                child: Text(
                  count,
                  style: TextStyle(
                      fontSize: 25,
                      height: 0.8,
                      fontWeight: FontWeight.bold,
                      color: Colors.red[700]),
                )),
            IconButton(onPressed: onremove, icon: const Icon(Icons.remove))
          ],
        ),
        const Spacer(),
        Text(
          "$price\$",
          style: TextStyle(
              color: Colors.red[400],
              fontSize: 26,
              fontWeight: FontWeight.bold,
              fontFamily: "sans"),
        )
      ],
    );
  }
}
