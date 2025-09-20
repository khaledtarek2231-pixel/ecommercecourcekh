import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class SignUpData {
  Crud crud;
  SignUpData(this.crud);

  signUp(String username, String password, String email, String phone) async {
    var response = await crud.postdata(AppLink.signup, {
      "username": username,
      "password": password,
      "email": email,
      "phone": phone,
    });
    return response.fold((l) => l, (r) => r);
  }
}
