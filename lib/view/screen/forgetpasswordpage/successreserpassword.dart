import 'package:ecommercecourcekh/controller/auth/successresetpassword_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessResetPassword extends StatelessWidget {
  const SuccessResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller =
        Get.put(SuccessResetPasswordControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Success Reset',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge),
      ),
      body: Container(
        padding:
            const EdgeInsets.only(right: 20, left: 20, bottom: 20, top: 150),
        child: Column(
          children: [
            const Text(
              "Press The IconButton To Go To Login",
              style: TextStyle(fontWeight: FontWeight.bold),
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
            const Text(
              "Welcome You Reset Password Has been Done ",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
