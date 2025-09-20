import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:flutter/material.dart';

class CustomCardCart extends StatelessWidget {
  final String itemsname;
  final String price;
  final String count;
  final String iamgename;
  final void Function()? onadd;
  final void Function()? ondelete;

  const CustomCardCart(
      {super.key,
      required this.itemsname,
      required this.price,
      required this.count,
      required this.iamgename,
      required this.onadd,
      required this.ondelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Expanded(
              flex: 2,
              child: CachedNetworkImage(
                imageUrl: "${AppLink.imagesitems}/$iamgename",
                fit: BoxFit.fill,
              )),
          Expanded(
              flex: 3,
              child: ListTile(
                title: Text(
                  itemsname,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  price,
                  style: const TextStyle(
                      fontFamily: "sans",
                      color: AppColor.primaryColortwo,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              )),
          Expanded(
              child: Column(
            children: [
              IconButton(
                onPressed: onadd,
                icon: const Icon(Icons.add),
              ),
              Text(
                count,
                style: const TextStyle(
                    color: AppColor.primaryColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
              IconButton(
                onPressed: ondelete,
                icon: const Icon(Icons.remove),
              ),
            ],
          ))
        ],
      ),
    );
  }
}
