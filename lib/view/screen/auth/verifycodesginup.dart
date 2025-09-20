import 'package:ecommercecourcekh/controller/auth/verifycodesginup_controller.dart';
import 'package:ecommercecourcekh/core/class/handlingdataview.dart';
import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/view/widget/auth/custombodytext.dart';
import 'package:ecommercecourcekh/view/widget/auth/customtextauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class VerifycodeSginUp extends StatelessWidget {
  const VerifycodeSginUp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerifycodeSginupControllerImp());
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Verification Code'.tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
        ),
        body: GetBuilder<VerifycodeSginupControllerImp>(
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
                            const Customtextauth(text: "Check Your Code"),
                            const SizedBox(
                              height: 22,
                            ),
                            const Custombodytextauth(
                                body:
                                    "Please Enter Your Digit Code That Has Sent To "),
                            Center(child: Text(controller.email!)),
                            const SizedBox(
                              height: 34,
                            ),
                            OtpTextField(
                              borderWidth: 03.00,
                              borderRadius: BorderRadius.circular(15),
                              fieldWidth: 50.00,
                              numberOfFields: 5,
                              borderColor: AppColor.colorapp,
                              //set to true to show as box or false to show as dash
                              showFieldAsBox: true,
                              //runs when a code is typed in
                              onCodeChanged: (String code) {
                                //handle validation or checks here
                              },
                              //runs when every textfield is filled
                              onSubmit: (String verificationCode) {
                                controller.gotosuccesssginup(verificationCode);
                              }, // end onSubmit
                            ),
                            const SizedBox(
                              height: 70,
                            ),
                            Center(
                              child: InkWell(
                                onTap: () {
                                  controller.resend();
                                },
                                child: Text(
                                  "Resend Verifycode".tr,
                                  style: const TextStyle(
                                      color: AppColor.colorapp,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20),
                                ),
                              ),
                            )
                          ],
                        ),
                      )),
                )));
  }
}
