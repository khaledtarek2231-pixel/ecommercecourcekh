import 'package:ecommercecourcekh/core/class/statuesrequest.dart';

handlingdatacontroller(response) async {
  if (response is StatusRequest) {
    return response;
  } else {
    return StatusRequest.success;
  }
}
