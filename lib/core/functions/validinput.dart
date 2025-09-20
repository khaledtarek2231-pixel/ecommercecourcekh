import 'package:get/get.dart';

validinput(String val, int min, int max, String tyep) {
  if (val.isEmpty) {
    return "value Can't Be Empty";
  }
  if (tyep == "username") {
    if (!GetUtils.isUsername(val)) {
      return "Not Vaild Userane";
    }
  }

  if (tyep == "email") {
    if (!GetUtils.isEmail(val)) {
      return "Not Valid Email";
    }
  }

  if (tyep == "phone") {
    if (!GetUtils.isPhoneNumber(val)) {
      return "Not Valid Phone";
    }
  }

  if (val.length < min) {
    return "value Can't Be Less Than $min";
  }
  if (val.length > max) {
    return "value Can't Be more Than $max";
  }
}
