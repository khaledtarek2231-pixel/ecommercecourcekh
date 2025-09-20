import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class OffersData {
  Crud crud;
  OffersData(this.crud);

  getOffersdata() async {
    var response = await crud.postdata(AppLink.offers, {});
    return response.fold((l) => l, (r) => r);
  }
}
