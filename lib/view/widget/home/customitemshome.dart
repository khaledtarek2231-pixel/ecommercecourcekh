import 'package:ecommercecourcekh/controller/home_controller.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListItemsHome extends GetView<HomeControllerImp> {
  const ListItemsHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Container(
        child: ListView.separated(
          separatorBuilder: (context, i) => const SizedBox(
            width: 10,
          ),
          scrollDirection: Axis.horizontal,
          itemCount: controller.items.length,
          itemBuilder: (BuildContext context, int index) {
            return Items(
              itemsModel: ItemsModel.fromJson(controller.items[index]),
            );
          },
        ),
      ),
    );
  }
}

class Items extends GetView<HomeControllerImp> {
  final ItemsModel itemsModel;
  const Items({super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.gotoItemsdetails(itemsModel);
      },
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            child: Image.network(
                height: 110,
                width: 185,
                "${AppLink.imagesitems}/${itemsModel.itemsImage}"),
          ),
          Container(
              width: 200,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.black.withOpacity(0.3),
              )),
          Positioned(
              bottom: 4,
              left: 5,
              child: Text(
                  "${transleatDataBase(itemsModel.itemsNameAr, itemsModel.itemsName)}",
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18)))
        ],
      ),
    );
  }
}
