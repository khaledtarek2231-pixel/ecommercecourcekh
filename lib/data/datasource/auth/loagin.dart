import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class LoaginData {
  Crud crud;
  LoaginData(this.crud);

  loagind(String email, String password) async {
    var response = await crud.postdata(AppLink.loagin, {
      "email": email,
      "password": password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
