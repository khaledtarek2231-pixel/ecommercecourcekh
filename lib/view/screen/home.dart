import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommercecourcekh/controller/home_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/functions/transletdatabase.dart';
import 'package:ecommercecourcekh/data/model/itemsmodel.dart';
import 'package:ecommercecourcekh/linkapi.dart';
import 'package:ecommercecourcekh/view/widget/customappbar.dart';
import 'package:ecommercecourcekh/view/widget/home/customcateforieshome.dart';
import 'package:ecommercecourcekh/view/widget/home/customhomecard.dart';
import 'package:ecommercecourcekh/view/widget/home/customitemshome.dart';
import 'package:ecommercecourcekh/view/widget/home/customtitletext.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());

    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Container(
          padding: const EdgeInsets.only(top: 8, left: 8, right: 5),
          child: ListView(
            children: [
              Customappbar(
                hintText: "Find Product".tr,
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
              Handlingdataview(
                statusRequest: controller.statusRequest,
                widget: !controller.isSearch
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Customhomecard(
                            title:
                                "${transleatDataBase(controller.textsettingtitleAr, controller.texttitle)}",
                            subtitle:
                                "${transleatDataBase(controller.textsettingbodyAr, controller.textbody)}",
                          ),
                          const Customtexttitle(texttitle: "Categories"),
                          const SizedBox(
                            height: 10,
                          ),
                          const ListCategoriseHome(),
                          const SizedBox(
                            height: 20,
                          ),
                          const Customtexttitle(
                              texttitle: "Top Selling Product"),
                          const SizedBox(
                            height: 10,
                          ),
                          const ListItemsHome(),
                          // Customtexttitle(texttitle: "Offer For You"),
                          // ListItemsHome(),
                        ],
                      )
                    : ListmixitemsSearch(
                        listitemsmodel: controller.searchitems),
              )
            ],
          )),
    );
  }
}

class ListmixitemsSearch extends GetView<HomeControllerImp> {
  final List<ItemsModel> listitemsmodel;
  const ListmixitemsSearch({super.key, required this.listitemsmodel});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: listitemsmodel.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            controller.gotoItemsdetails(listitemsmodel[index]);
          },
          child: Card(
            child: Container(
              padding: const EdgeInsets.only(top: 10),
              margin: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: CachedNetworkImage(
                      imageUrl:
                          "${AppLink.imagesitems}/${listitemsmodel[index].itemsImage}",
                      placeholder: (context, url) =>
                          const CircularProgressIndicator(),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                  Expanded(
                      flex: 2,
                      child: ListTile(
                        title: Text(
                          transleatDataBase(
                              "${listitemsmodel[index].itemsNameAr}",
                              "${listitemsmodel[index].itemsName}"),
                          style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          transleatDataBase(
                            "${listitemsmodel[index].categoriesName}",
                            "${listitemsmodel[index].categoriesNameAr}",
                          ),
                          style: const TextStyle(
                              fontSize: 18,
                              color: AppColor.red,
                              fontWeight: FontWeight.bold),
                        ),
                        trailing: Text(
                          "${listitemsmodel[index].itemsPrice} \$",
                          style: const TextStyle(
                              fontSize: 22,
                              color: AppColor.colorapp,
                              fontWeight: FontWeight.bold),
                        ),
                      )),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
