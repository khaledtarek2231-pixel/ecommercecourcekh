import 'package:ecommercecourcekh/controller/forgetpasswordcont/resetpassword_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/view/widget/auth/customauthtextform.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombodytext.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombuttonauth.dart';

import 'package:ecommercecourcekh/view/widget/auth/customtextauth.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/functions/validinput.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ResetPasswordControllerImp());
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('R Password',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
        ),
        body: GetBuilder<ResetPasswordControllerImp>(
          builder: (controller) => HandlingdataRequest(
            statusRequest: controller.statusRequest,
            widget: Container(
                padding: const EdgeInsets.all(15),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      const SizedBox(
                        height: 44,
                      ),
                      const Customtextauth(text: "Reset Password"),
                      const SizedBox(
                        height: 22,
                      ),
                      const Custombodytextauth(
                          body: "Now You Can Change You Password"),
                      const SizedBox(
                        height: 34,
                      ),
                      GetBuilder<ResetPasswordControllerImp>(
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
                          hintText: "Enter Your Password",
                          lable: "Password",
                          iconData: Icons.lock_outline,
                        ),
                      ),
                      GetBuilder<ResetPasswordControllerImp>(
                        builder: (khaled) => Customtextformauth(
                          obscureText: controller.isshowrepassword,
                          ontap: () {
                            khaled.showrePassword();
                          },
                          isNumber: false,
                          valid: (val) {
                            return validinput(val!, 6, 25, "password");
                          },
                          mycontroller: khaled.repassword,
                          hintText: "Please Put Agian Your Password",
                          lable: "Repassword",
                          iconData: Icons.lock_outline,
                        ),
                      ),
                      CustomButtonAuth(
                        onPressed: () {
                          controller.resetpassword();
                        },
                        text: "Save",
                      ),
                    ],
                  ),
                )),
          ),
        ));
  }
}
