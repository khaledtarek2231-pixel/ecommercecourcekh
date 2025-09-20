import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class TestData {
  Crud crud;
  TestData(this.crud);

  getdata() async {
    var response = await crud.postdata(AppLink.test, {});
    return response.fold((l) => l, (r) => r);
  }
}
