import 'package:ecommercecourcekh/controller/auth/successsginup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessSginup extends StatelessWidget {
  const SuccessSginup({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessSginUpControllerImp controller =
        Get.put(SuccessSginUpControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Success SginUp'.tr,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge),
      ),
      body: Container(
        padding:
            const EdgeInsets.only(right: 20, left: 20, bottom: 20, top: 150),
        child: Column(
          children: [
            Text(
              "Press The IconButton To Login".tr,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Center(
              child: IconButton(
                  onPressed: () {
                    controller.gotologin();
                  },
                  icon: const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                    size: 200,
                  )),
            ),
            Text(
              "Welcome! You have signed up successfully".tr,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
