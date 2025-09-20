import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class ArchiveOrdersData {
  Crud crud;
  ArchiveOrdersData(this.crud);

  archiveOrders(String userid) async {
    var response =
        await crud.postdata(AppLink.archiveOrders, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }
}

class RatingOrdersData {
  Crud crud;
  RatingOrdersData(this.crud);

  ratingOrders(String orderid, String note, double rate) async {
    var response = await crud.postdata(AppLink.rateOrders,
        {"orderid": orderid, "note": note, "rate": rate.toString()});
    return response.fold((l) => l, (r) => r);
  }
}
