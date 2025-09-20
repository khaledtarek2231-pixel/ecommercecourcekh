import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class MyfavoriteData {
  Crud crud;
  MyfavoriteData(this.crud);
  getalldata(String usersid) async {
    var response = await crud.postdata(AppLink.myfvorite, {
      "usersid": usersid,
    });
    return response.fold((l) => l, (r) => r);
  }

  deletefromfavorite(int favoriteid) async {
    var response = await crud.postdata(AppLink.deletefromfav, {
      "favoriteid": favoriteid.toString(),
    });
    return response.fold((l) => l, (r) => r);
  }
}
