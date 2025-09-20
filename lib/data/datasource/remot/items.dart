import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);

  getdata(String usersid, String categid) async {
    var response = await crud.postdata(AppLink.items, {
      "usersid": usersid,
      "id": categid.toString(),
    });
    return response.fold((l) => l, (r) => r);
  }
}

class RatingItemsData {
  Crud crud;
  RatingItemsData(this.crud);

  getrate(String usersid, String itemsid, String rate) async {
    var response = await crud.postdata(AppLink.ratingitems,
        {"usersid": usersid, "itemsid": itemsid, "rating": rate});
    return response.fold((l) => l, (r) => r);
  }
}
