import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class SearchItemsData {
  Crud crud;
  SearchItemsData(this.crud);

  getdata(String search) async {
    var response = await crud.postdata(AppLink.search, {
      "search": search,
    });
    return response.fold((l) => l, (r) => r);
  }
}
