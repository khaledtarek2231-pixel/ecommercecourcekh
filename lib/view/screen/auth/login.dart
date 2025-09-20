import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/functions/alertexitback.dart';
import 'package:ecommercecourcekh/view/widget/auth/customauthtextform.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombodytext.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombuttonauth.dart';
import 'package:ecommercecourcekh/view/widget/auth/customlogoauth.dart';
import 'package:ecommercecourcekh/view/widget/auth/customtextauth.dart';
import 'package:ecommercecourcekh/view/widget/auth/customtextsgininorsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/auth/loginauth_controller.dart';
import '../../../core/functions/validinput.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    return WillPopScope(
      onWillPop: () => alertExite(context),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Sign In'.tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
        ),
        body: GetBuilder<LoginControllerImp>(
          builder: (controller) => HandlingdataRequest(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: EdgeInsets.all(15),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      const CustomLogoauth(),
                      const SizedBox(
                        height: 10,
                      ),
                      const Customtextauth(text: "Welcome Back"),
                      const SizedBox(
                        height: 10,
                      ),
                      const Custombodytextauth(body: "Sgin In with Your Email"),
                      const SizedBox(
                        height: 20,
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
                      GetBuilder<LoginControllerImp>(
                        builder: (controller) => Customtextformauth(
                          obscureText: controller.isshowPassword,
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
                      InkWell(
                        onTap: () {
                          controller.gotoforgetpassword();
                        },
                        child: Text(
                          "ForgetYourPassword".tr,
                          textAlign: TextAlign.end,
                        ),
                      ),
                      CustomButtonAuth(
                        onPressed: () {
                          controller.login();
                        },
                        text: "Sign In",
                      ),
                      CustomtextSgininOrSginup(
                        text: "Don't have an Account?",
                        textinkwell: "SignUp",
                        onTap: () {
                          controller.gotosginup();
                        },
                      )
                    ],
                  ),
                ),
              )),
        ),
      ),
    );
  }
}
