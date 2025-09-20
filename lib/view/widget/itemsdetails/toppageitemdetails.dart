import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/controller/Itemsdetails_controller.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopPageItemDetails extends GetView<ItemsdetailsControllerImp> {
  const TopPageItemDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 220,
          decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.all(Radius.circular(30))),
        ),
        Positioned(
          top: 25,
          right: Get.width / 8,
          left: Get.width / 8,
          child: Hero(
            tag: "${controller.itemsmodel.itemsId}",
            child: CachedNetworkImage(
              imageUrl:
                  "${AppLink.imagesitems}/${controller.itemsmodel.itemsImage!}",
              height: 150,
              fit: BoxFit.fill,
            ),
          ),
        )
      ],
    );
  }
}
