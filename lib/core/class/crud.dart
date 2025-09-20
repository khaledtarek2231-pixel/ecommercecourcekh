import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:ecommercecourcekh/core/class/statuesrequest.dart';
import 'package:ecommercecourcekh/core/functions/checkinternet.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, Map>> postdata(String linkurl, Map data) async {
    // try {
    if (await checkInternet()) {
      var respo = await http.post(Uri.parse(linkurl), body: data);
      // print("Response status: ${respo.statusCode}");
      // print("Response body: ${respo.body}");

      if (respo.statusCode == 200 || respo.statusCode == 201) {
        Map responsebody = jsonDecode(respo.body);

        return Right(responsebody);
      } else {
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }
}
  //  catch (_) {
  //   return const Left(StatusRequest.serverexption);
  // }
  // }







// crud 
// statusrequest
// handlingdatacont
// test_data
// test_controller
// test_view