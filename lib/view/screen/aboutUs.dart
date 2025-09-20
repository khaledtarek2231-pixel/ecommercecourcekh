import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class AbouUsPage extends StatelessWidget {
  const AbouUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Abou Us'.tr),
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(5),
        child: ListView(
          children: [
            const SizedBox(
              height: 20,
            ),
            Card(
              child: Text(
                "- The About Us page of your website is an essential source of information for anyone who wants to know more about your business."
                    .tr,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Card(
              child: Text(
                "- It is where you showcase your history, the unique value of your work, your mission and vision, and the audiences you serve."
                    .tr,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Card(
              child: Text(
                "- Together, the design, written content, and visual elements of an About Us page tell an important story about who you are and what matters to you."
                    .tr,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "- How can you make the most of this integral part of your marketing strategy?"
                  .tr,
              style: const TextStyle(
                  color: AppColor.colorapp,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: "sans"),
            ),
            const SizedBox(
              height: 20,
            ),
            Card(
              child: Text(
                "- In this article, discover what makes an exceptional About Us page and find 25 examples to inspire your own page design and content."
                    .tr,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Card(
                child: ListTile(
              title: Text(
                "Contact Us On Whats App".tr,
                style: const TextStyle(
                    fontSize: 20,
                    color: AppColor.colorapp,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
              subtitle: Text(
                "+971566195063".tr,
                style: const TextStyle(
                    fontSize: 18,
                    color: AppColor.grey,
                    fontWeight: FontWeight.bold,
                    fontFamily: "sans"),
              ),
              leading: const Icon(Icons.chat_outlined),
            ))
          ],
        ),
      ),
    );
  }
}
