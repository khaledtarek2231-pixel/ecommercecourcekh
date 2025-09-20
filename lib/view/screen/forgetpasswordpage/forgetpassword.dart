import 'package:ecommercecourcekh/controller/forgetpasswordcont/forgetpass_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/view/widget/auth/customauthtextform.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombodytext.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombuttonauth.dart';
import 'package:ecommercecourcekh/view/widget/auth/customtextauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/functions/validinput.dart';

class Forgetpassword extends StatelessWidget {
  const Forgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetPasswordControllerImp());
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Forget Password',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
        ),
        body: GetBuilder<ForgetPasswordControllerImp>(
          builder: (controller) => HandlingdataRequest(
            statusRequest: controller.statusRequest,
            widget: Container(
                padding: EdgeInsets.all(15),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      const SizedBox(
                        height: 44,
                      ),
                      const Customtextauth(text: "Forget Your Password.!"),
                      const SizedBox(
                        height: 22,
                      ),
                      const Custombodytextauth(
                          body: "Just a Few Mintets And You Wiil Get It Back."),
                      const SizedBox(
                        height: 50,
                      ),
                      Customtextformauth(
                        isNumber: false,
                        valid: (val) {
                          return validinput(val!, 10, 35, "email");
                        },
                        mycontroller: controller.email,
                        hintText: "Enter Your Email",
                        lable: "Email",
                        iconData: Icons.email_outlined,
                      ),
                      CustomButtonAuth(
                        onPressed: () {
                          controller.checkemail();
                        },
                        text: "Cheek it",
                      ),
                    ],
                  ),
                )),
          ),
        ));
  }
}
