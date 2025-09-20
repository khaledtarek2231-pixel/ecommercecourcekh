import 'package:ecommercecourcekh/controller/homescreen_controller.dart';
import 'package:ecommercecourcekh/view/widget/home/custombuttonappbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomButtonAppbarHome extends StatelessWidget {
  const CustomButtonAppbarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomescreenControllerImp>(
      builder: (controller) => BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          children: [
            ...List.generate(controller.listpages.length + 1, (index) {
              int i = index > 2 ? index - 1 : index;
              return index == 2
                  ? const Spacer()
                  : Custombuttonappbar(
                      texttitle: controller.pagesName[i]['title'],
                      onPressed: () {
                        controller.changepages(i);
                      },
                      iconData: controller.pagesName[i]['icon'],
                      acttiv: controller.cureentpage == i ? true : false);
            })
          ],
        ),
      ),
    );
  }
}
