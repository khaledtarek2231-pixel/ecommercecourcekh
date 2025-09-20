import 'package:ecommercecourcekh/controller/favorite_controller.dart';
import 'package:ecommercecourcekh/controller/offers_data_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/view/screen/home.dart';
import 'package:ecommercecourcekh/view/widget/customappbar.dart';
import 'package:ecommercecourcekh/view/widget/offers/customlistoffers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OffersViewPage extends StatelessWidget {
  const OffersViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OffersDataController());
    Get.put(FavoriteController());

    return GetBuilder<OffersDataController>(
        builder: (controller) => Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: ListView(
                children: [
                  Customappbar(
                    hintText: "findproduct",
                    mycontroller: controller.search,
                    onPressedSearch: () {
                      controller.onPressSearch();
                    },
                    onChanged: (val) {
                      controller.oncheck(val);
                    },
                    onpressednotifications: () {},
                    onpressefavorite: () {
                      Get.toNamed(AppRoutes.myfavorite);
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Handlingdataview(
                    statusRequest: controller.statusRequest,
                    widget: !controller.isSearch
                        ? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: controller.data.length,
                            itemBuilder: (BuildContext context, int index) {
                              return CustomListOffers(
                                  itemsModel: controller.data[index]);
                            },
                          )
                        : ListmixitemsSearch(
                            listitemsmodel: controller.searchitems),
                  ),
                ],
              ),
            ));
  }
}
