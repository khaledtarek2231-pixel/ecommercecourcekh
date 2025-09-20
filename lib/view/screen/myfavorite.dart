import 'package:ecommercecourcekh/controller/myfavorite_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/view/screen/home.dart';
import 'package:ecommercecourcekh/view/widget/customappbar.dart';
import 'package:ecommercecourcekh/view/widget/customlistitemmyfavorite.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Myfavorite extends StatelessWidget {
  const Myfavorite({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(MyfavoriteController());

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(5),
        child: GetBuilder<MyfavoriteController>(
          builder: (controller) => ListView(
            children: [
              Customappbar(
                hintText: "Find Product",
                mycontroller: controller.search,
                onPressedSearch: () {
                  controller.onPressSearch();
                },
                onChanged: (val) {
                  controller.oncheck(val);
                },
                onpressednotifications: () {
                  controller.gotoYouNotifications();
                },
                onpressefavorite: () {
                  controller.gotoMyFavoret();
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: !controller.isSearch
                      ? GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.data.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2, childAspectRatio: 0.7),
                          itemBuilder: (context, index) {
                            return CustomListItemsMyFavorite(
                                myFavoriteModel: controller.data[index]);
                          })
                      : ListmixitemsSearch(
                          listitemsmodel: controller.searchitems))
            ],
          ),
        ),
      ),
    );
  }
}
