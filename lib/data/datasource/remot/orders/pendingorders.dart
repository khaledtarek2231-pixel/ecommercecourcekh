import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class PendingOrders {
  Crud crud;
  PendingOrders(this.crud);

  pendingOrders(String userid) async {
    var response =
        await crud.postdata(AppLink.pendingOrders, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }
}

class DeleteOrders {
  Crud crud;
  DeleteOrders(this.crud);

  deleteOrders(String orderid) async {
    var response =
        await crud.postdata(AppLink.deleteOrders, {"orderid": orderid});
    return response.fold((l) => l, (r) => r);
  }
}
