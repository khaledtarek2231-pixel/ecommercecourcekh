import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/controller/myfavorite_controller.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/myfavoritemodel.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListItemsMyFavorite extends GetView<MyfavoriteController> {
  final MyFavoriteModel myFavoriteModel;
  const CustomListItemsMyFavorite({super.key, required this.myFavoriteModel});

  @override
  Widget build(BuildContext context) {
    // MyfavoriteController myfavoriteController = Get.put(MyfavoriteController());
    return InkWell(
      onTap: () {},
      child: Card(
        child: Container(
          margin: const EdgeInsets.only(top: 15, left: 10, right: 10),
          height: 150,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: "${myFavoriteModel.itemsId}",
                child: CachedNetworkImage(
                    fit: BoxFit.fill,
                    height: 100,
                    imageUrl:
                        "${AppLink.imagesitems}/${myFavoriteModel.itemsImage}"),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                transleatDataBase(
                    myFavoriteModel.itemsNameAr, myFavoriteModel.itemsName),
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 18),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Ratingitems".tr,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                  Row(
                    children: [
                      ...List.generate(
                          5, (i) => const Icon(size: 15, Icons.star))
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 7,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "${myFavoriteModel.itemsPrice} \$",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        fontFamily: "sans",
                        fontSize: 18),
                  ),
                  IconButton(
                      onPressed: () {
                        controller
                            .deletefromfavorite(myFavoriteModel.favoriteeId!);
                      },
                      icon: const Icon(Icons.delete_outline_outlined)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
