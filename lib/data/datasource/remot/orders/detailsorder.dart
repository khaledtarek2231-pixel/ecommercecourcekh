import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class DetailsOrdersData {
  Crud crud;
  DetailsOrdersData(this.crud);

  detailsOrders(String orderid) async {
    var response =
        await crud.postdata(AppLink.detailsOrders, {"orderid": orderid});
    return response.fold((l) => l, (r) => r);
  }
}
