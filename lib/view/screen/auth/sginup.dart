import 'package:ecommercecourcekh/controller/auth/sginupauth_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/functions/alertexitback.dart';
import 'package:ecommercecourcekh/core/functions/validinput.dart';
import 'package:ecommercecourcekh/view/widget/auth/customauthtextform.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombodytext.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombuttonauth.dart';
import 'package:ecommercecourcekh/view/widget/auth/customlogosginup.dart';

import 'package:ecommercecourcekh/view/widget/auth/customtextauth.dart';
import 'package:ecommercecourcekh/view/widget/auth/customtextsgininorsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SginUp extends StatelessWidget {
  const SginUp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignUpControllerImp());
    return WillPopScope(
      onWillPop: () => alertExite(context),
      child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text('Sign Up'.tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge),
          ),
          body: GetBuilder<SignUpControllerImp>(
              builder: (controller) => HandlingdataRequest(
                    statusRequest: controller.statusRequest,
                    widget: Container(
                        padding: const EdgeInsets.all(15),
                        child: Form(
                          key: controller.formstate,
                          child: ListView(
                            children: [
                              const CustomLogoauthSginup(),
                              const SizedBox(
                                height: 20,
                              ),
                              const Customtextauth(text: "Hello Partner"),
                              const SizedBox(
                                height: 20,
                              ),
                              const Custombodytextauth(
                                  body:
                                      "Sgin Up Now And Be Ready To Get More Orders."),
                              const SizedBox(
                                height: 30,
                              ),
                              Customtextformauth(
                                isNumber: false,
                                valid: (val) {
                                  return validinput(val!, 4, 15, "username");
                                },
                                mycontroller: controller.username,
                                hintText: "Enter Your Username",
                                lable: "Username",
                                iconData: Icons.person_2_outlined,
                              ),
                              Customtextformauth(
                                isNumber: false,
                                valid: (val) {
                                  return validinput(val!, 10, 35, "email");
                                },
                                mycontroller: controller.email,
                                hintText: "enteremail",
                                lable: "email",
                                iconData: Icons.email_outlined,
                              ),
                              Customtextformauth(
                                isNumber: true,
                                valid: (val) {
                                  return validinput(val!, 8, 12, "phone");
                                },
                                mycontroller: controller.phone,
                                hintText: "Enter Your Phone",
                                lable: "Phone",
                                iconData: Icons.phone_android_outlined,
                              ),
                              GetBuilder<SignUpControllerImp>(
                                builder: (controller) => Customtextformauth(
                                  obscureText: controller.isshowpassword,
                                  ontap: () {
                                    controller.showPassword();
                                  },
                                  isNumber: false,
                                  valid: (val) {
                                    return validinput(val!, 6, 25, "password");
                                  },
                                  mycontroller: controller.password,
                                  hintText: "enterpassword",
                                  lable: "password",
                                  iconData: Icons.lock_outline,
                                ),
                              ),
                              CustomButtonAuth(
                                onPressed: () {
                                  controller.signIn();
                                },
                                text: "Sign In",
                              ),
                              CustomtextSgininOrSginup(
                                text: "Have an Account",
                                textinkwell: "Sign In",
                                onTap: () {
                                  controller.gotologin();
                                },
                              )
                            ],
                          ),
                        )),
                  ))),
    );
  }
}
