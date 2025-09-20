import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class ResetPass {
  Crud crud;
  ResetPass(this.crud);

  postdata(String email, String password) async {
    var response = await crud.postdata(AppLink.restpassword, {
      "email": email,
      "password": password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
