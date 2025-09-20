import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class NotificationData {
  Crud crud;
  NotificationData(this.crud);

  getdata(String userid) async {
    var response =
        await crud.postdata(AppLink.notification, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }
}
