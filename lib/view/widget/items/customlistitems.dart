import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/controller/favorite_controller.dart';
import 'package:ecommercecourcekh/controller/items_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/cartmodel.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class CustomListItems extends GetView<ItemsControllerImp> {
  final ItemsModel itemsModel;
  final CartModel cartmodel;
  const CustomListItems(
      {super.key, required this.itemsModel, required this.cartmodel});

  @override
  Widget build(BuildContext context) {
    ItemsControllerImp controller = Get.put(ItemsControllerImp());

    return InkWell(
      onTap: () {
        controller.gotoItemsdetails(itemsModel, CartModel);
      },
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
                        height: 115,
                        imageUrl:
                            "${AppLink.imagesitems}/${itemsModel.itemsImage}"),
                  ),
                  const SizedBox(
                    height: 10,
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
                    height: 10,
                  ),
                  GetBuilder<ItemsControllerImp>(
                    builder: (con) => RatingBar.builder(
                      initialRating:
                          con.isRated[itemsModel.itemsId]?.toDouble() ?? 0.0,
                      minRating: 3,
                      direction: Axis.horizontal,
                      allowHalfRating: false,
                      itemCount: 5,
                      itemSize: 35,
                      itemBuilder: (context, int) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        if (con.isRated[itemsModel.itemsId] != rating) {
                          con.getrate(itemsModel.itemsId!, rating);
                        }
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "${controller.deliverytime} ",
                        style: const TextStyle(
                            fontFamily: "sans",
                            color: AppColor.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 17),
                        textAlign: TextAlign.center,
                      ),
                      Text("Minutes".tr),
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        child: const Icon(
                          Icons.delivery_dining_outlined,
                          size: 30,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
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
                  top: -2,
                  left: -5,
                  height: 55,
                  width: 58,
                  child: transleatDataBase(
                    Image.asset(
                      Appimages.salekhaledAr,
                    ),
                    Image.asset(
                      Appimages.salekhaled,
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}
