import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/imagesassets.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Handlingdataview extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const Handlingdataview(
      {super.key, required this.statusRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
            child: Lottie.asset(Appimages.loading, width: 400, height: 600))
        : statusRequest == StatusRequest.offlinefailure
            ? Center(
                child: Lottie.asset(Appimages.offline, width: 400, height: 600))
            : statusRequest == StatusRequest.serverfailure
                ? Center(
                    child: Lottie.asset(Appimages.serverf,
                        width: 400, height: 600))
                : statusRequest == StatusRequest.noData
                    ? Center(
                        child: Lottie.asset(Appimages.nodata,
                            width: 400, height: 600, repeat: true))
                    : widget;
  }
}

class HandlingdataRequest extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingdataRequest(
      {super.key, required this.statusRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
            child: Lottie.asset(Appimages.loading,
                width: 250, height: 250, fit: BoxFit.contain))
        : statusRequest == StatusRequest.offlinefailure
            ? Center(
                child: Lottie.asset(Appimages.offline,
                    width: 250, height: 250, fit: BoxFit.fitWidth))
            : statusRequest == StatusRequest.serverfailure
                ? Center(
                    child: Lottie.asset(Appimages.serverf,
                        width: 250, height: 250, fit: BoxFit.fitWidth))
                : widget;
  }
}
