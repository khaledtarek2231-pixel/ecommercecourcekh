import 'package:ecommercecourcekh/controller/items_controller.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListCateItems extends GetView<ItemsControllerImp> {
  const ListCateItems({super.key});

  @override
  Widget build(BuildContext context) {
    ItemsControllerImp controller = Get.put(ItemsControllerImp());
    return SizedBox(
      height: 40,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => const SizedBox(
                width: 10,
              ),
          itemCount: controller.categories.length,
          itemBuilder: (context, index) {
            return Categories(
              i: index,
              categoriesModel:
                  CategoriesModel.fromJson(controller.categories[index]),
            );
          }),
    );
  }
}

class Categories extends GetView<ItemsControllerImp> {
  final CategoriesModel categoriesModel;
  final int? i;
  const Categories({super.key, required this.categoriesModel, required this.i});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.cangecate(i!, categoriesModel.categoriesId!.toString());
      },
      child: Column(
        children: [
          GetBuilder<ItemsControllerImp>(
            builder: (controller) => Container(
                padding: const EdgeInsets.only(bottom: 5, right: 7, left: 7),
                decoration: controller.selectedcate == i
                    ? const BoxDecoration(
                        border: Border(
                            bottom: BorderSide(width: 4, color: Colors.red)))
                    : null,
                child: Text(
                  "${transleatDataBase(categoriesModel.categoriesNameAr, categoriesModel.categoriesName)}",
                  style: const TextStyle(
                      fontSize: 19, fontWeight: FontWeight.bold),
                )),
          ),
        ],
      ),
    );
  }
}
