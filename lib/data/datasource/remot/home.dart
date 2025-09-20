import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class HomeData {
  Crud crud;
  HomeData(this.crud);

  getdata() async {
    var response = await crud.postdata(AppLink.homepage, {});
    return response.fold((l) => l, (r) => r);
  }
}
