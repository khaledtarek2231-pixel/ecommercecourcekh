import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class VerifyPass {
  Crud crud;
  VerifyPass(this.crud);

  postdata(String email, String verifycode) async {
    var response = await crud.postdata(AppLink.verifypas, {
      "email": email,
      "verifycode": verifycode,
    });
    return response.fold((l) => l, (r) => r);
  }
}
