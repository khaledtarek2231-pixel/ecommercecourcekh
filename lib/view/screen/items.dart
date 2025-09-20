import 'package:ecommercecourcekh/controller/favorite_controller.dart';
import 'package:ecommercecourcekh/controller/items_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/data/model/cartmodel.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:ecommercecourcekh/view/screen/home.dart';
import 'package:ecommercecourcekh/view/widget/customappbar.dart';
import 'package:ecommercecourcekh/view/widget/items/customlistcateitems.dart';
import 'package:ecommercecourcekh/view/widget/items/customlistitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsCategPage extends StatelessWidget {
  const ItemsCategPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    FavoriteController favoriteController = Get.put(FavoriteController());
    ItemsControllerImp controller = Get.put(ItemsControllerImp());
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(top: 10, left: 5, right: 5),
        child: ListView(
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
              height: 20,
            ),
            const ListCateItems(),
            const SizedBox(
              height: 10,
            ),
            GetBuilder<ItemsControllerImp>(
                builder: (controller) => Handlingdataview(
                      statusRequest: controller.statusRequest,
                      widget: !controller.isSearch
                          ? GridView.builder(
                              padding: const EdgeInsets.all(5),
                              shrinkWrap: true,
                              itemCount: controller.data.length,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2, childAspectRatio: 0.5),
                              itemBuilder: (BuildContext context, index) {
                                favoriteController.isFavorite[
                                        controller.data[index]['items_id']] =
                                    controller.data[index]['fav'];
                                return CustomListItems(
                                  itemsModel: ItemsModel.fromJson(
                                      controller.data[index]),
                                  cartmodel: CartModel.fromJson(
                                      controller.data[index]),
                                );
                              })
                          : ListmixitemsSearch(
                              listitemsmodel: controller.searchitems),
                    )),
          ],
        ),
      ),
    );
  }
}













   // const SizedBox(
            //   height: 130,
            // ),
            // CustomButtomApp(
            //     onPressed: () {
            //       Get.back();
            //     },
            //     placeOrder: "<< Back")