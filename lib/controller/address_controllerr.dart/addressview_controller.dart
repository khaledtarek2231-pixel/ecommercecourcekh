import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/constant/routes.dart';
import 'package:ecommercecourcekh/core/servies/servies.dart';
import 'package:ecommercecourcekh/data/datasource/address/address.dart';
import 'package:ecommercecourcekh/data/model/addressmodel.dart';
import 'package:get/get.dart';
import '../../core/functions/handlingdatacont.dart';

class AddressviewController extends GetxController {
  late StatusRequest statusRequest;
  AddressData addressData = AddressData(Get.find());
  MyServices myServices = Get.find();
  List<AddressModel> data = [];

  getAllData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addressData
        .getAddressData(myServices.sharedPreferences.getString("id")!);
    print(
        "==========================================Controller $response===========================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => AddressModel.fromJson(e)));
        if (data.isEmpty) {
          statusRequest = StatusRequest.success;
        }
      } else {
        statusRequest = StatusRequest.noData;
      }
    }
    update();
  }

  deleteAddress(int addressid) {
    addressData.deleteAddress(addressid);
    data.removeWhere((e) => e.addressId == addressid);
    if (data.isEmpty) {
      Get.offAllNamed(
        AppRoutes.homepage,
      );
    }
    update();
  }

  @override
  void onInit() {
    getAllData();
    super.onInit();
  }
}
