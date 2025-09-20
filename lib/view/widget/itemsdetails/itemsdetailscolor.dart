import 'package:ecommercecourcekh/controller/Itemsdetails_controller.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsDetailsColor extends GetView<ItemsdetailsControllerImp> {
  const ItemsDetailsColor({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemsdetailsControllerImp>(
      builder: (controller) => Row(
        children: [
          ...List.generate(
            controller.itemsdetails.length,
            (index) => InkWell(
              onTap: () {
                controller.choiceColor(index);
              },
              child: Container(
                margin: const EdgeInsets.all(10),
                alignment: Alignment.center,
                padding: const EdgeInsets.only(bottom: 5),
                width: 70,
                height: 60,
                decoration: BoxDecoration(
                    color: controller.selectedColorIndex == index
                        ? controller.getColorFromString(
                            controller.itemsdetails[index]['color'].toString())
                        : AppColor.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black)),
                child: Text(
                  "${controller.itemsdetails[index]["name"]}",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: controller.selectedColorIndex == index
                          ? AppColor.white
                          : AppColor.black),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
