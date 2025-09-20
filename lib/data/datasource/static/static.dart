import 'package:ecommercecourcekh/core/constant/appcolor.dart';
import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:ecommercecourcekh/data/model/onboardingmodel.dart';
import 'package:get/get.dart';

List<OnBoardingmodel> onboardinglist = [
  OnBoardingmodel(
      title: "choose_p".tr,
      color: AppColor.primaryColor,
      body: "des1".tr,
      image: Appimages.onBoardingimageone),
  OnBoardingmodel(
      title: "easy".tr, body: "des2".tr, image: Appimages.onBoardingimagetwo),
  OnBoardingmodel(
      title: "Place Your Order".tr,
      color: AppColor.primaryColor,
      body: "des3".tr,
      image: Appimages.onBoardingimagethree),
  OnBoardingmodel(
      title: "Fast Delivery".tr,
      color: AppColor.primaryColor,
      body: "des4".tr,
      image: Appimages.onBoardingimagefour),
];
