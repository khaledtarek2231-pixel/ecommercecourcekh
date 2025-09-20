import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:ecommercecourcekh/linkapi.dart';

class AddressData {
  Crud crud;
  AddressData(this.crud);

  getAddressData(String usersid) async {
    var response = await crud.postdata(AppLink.addressview, {
      "addressusersid": usersid,
    });
    return response.fold((l) => l, (r) => r);
  }

  addAddress(String usersid, String name, String city, String street,
      String lat, String lang) async {
    var response = await crud.postdata(AppLink.addaddress, {
      "usersid": usersid,
      "name": name,
      "city": city,
      "street": street,
      "lat": lat,
      "lang": lang,
    });
    return response.fold((l) => l, (r) => r);
  }

  deleteAddress(int addressid) async {
    var response = await crud.postdata(AppLink.deleteaddress, {
      "addressid": addressid.toString(),
    });
    return response.fold((l) => l, (r) => r);
  }
}
