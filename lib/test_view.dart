import 'package:ecommercecourcekh/controller/test_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TestDataview extends StatelessWidget {
  const TestDataview({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TestController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('TestView'),
      ),
      body: GetBuilder<TestController>(builder: (controller) {
        return Handlingdataview(
          statusRequest: controller.statusRequest,
          widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (context, index) {
                return Text("${controller.data}");
              }),
        );
      }),
    );
  }
}
