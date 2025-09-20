import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/controller/favorite_controller.dart';
import 'package:ecommercecourcekh/controller/offers_data_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListOffers extends GetView<OffersDataController> {
  final ItemsModel itemsModel;
  const CustomListOffers({
    super.key,
    required this.itemsModel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Card(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 25,
                  ),
                  Hero(
                    tag: "${itemsModel.itemsId}",
                    child: CachedNetworkImage(
                        fit: BoxFit.fill,
                        height: 120,
                        imageUrl:
                            "${AppLink.imagesitems}/${itemsModel.itemsImage}"),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    transleatDataBase(
                        itemsModel.itemsNameAr, itemsModel.itemsName),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 18),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       "Rating 3.9",
                  //       style: TextStyle(
                  //           color: Colors.grey.shade600, fontSize: 15),
                  //       textAlign: TextAlign.center,
                  //     ),
                  //     Row(
                  //       children: [
                  //         ...List.generate(
                  //             5, (i) => const Icon(size: 15, Icons.star))
                  //       ],
                  //     )
                  //   ],
                  // ),
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          if (itemsModel.itemsDiscount != 0)
                            Text(
                              "${itemsModel.itemsPrice} \$",
                              style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                  fontFamily: "sans",
                                  fontSize: 15),
                            ),
                          itemsModel.itemsDiscount == 0
                              ? Text(
                                  "${itemsModel.itemspriceafterdiscount}\$",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.red,
                                      fontFamily: "sans",
                                      fontSize: 30),
                                )
                              : Text(
                                  "${itemsModel.itemspriceafterdiscount}\$",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.black,
                                      fontFamily: "sans",
                                      fontSize: 30),
                                ),
                        ],
                      ),
                      GetBuilder<FavoriteController>(
                          builder: (controller) => IconButton(
                              onPressed: () {
                                if (controller.isFavorite[itemsModel.itemsId] ==
                                    1) {
                                  controller.setFavorite(itemsModel.itemsId, 0);
                                  controller
                                      .removefa(itemsModel.itemsId.toString());
                                } else {
                                  controller.setFavorite(itemsModel.itemsId, 1);
                                  controller.addfavorite(
                                      itemsModel.itemsId.toString());
                                }
                              },
                              icon: Icon(
                                controller.isFavorite[itemsModel.itemsId] == 1
                                    ? Icons.favorite
                                    : Icons.favorite_outline_rounded,
                                color: AppColor.colorapp,
                                size: 30,
                              ))),
                    ],
                  )
                ],
              ),
            ),
            if (itemsModel.itemsDiscount != 0)
              Positioned(
                top: -3,
                left: 4,
                height: 55,
                width: 55,
                child: Image.asset(
                  Appimages.salekhaled,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
