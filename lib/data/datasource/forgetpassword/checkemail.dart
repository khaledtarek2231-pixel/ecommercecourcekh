import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class CheckEmail {
  Crud crud;
  CheckEmail(this.crud);

  postdata(String email) async {
    var response = await crud.postdata(AppLink.checkEmail, {
      "email": email,
    });
    return response.fold((l) => l, (r) => r);
  }
}
