// import 'package:ecommercecourcekh/controller/auth/sginupauth_controller.dart';
import 'package:ecommercecourcekh/controller/test_controller.dart';
import 'package:ecommercecourcekh/core/class/crud.dart';
import 'package:get/get.dart';

class MyBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut(() => SginupControllerImp(), fenix: true);
    Get.put(Crud());
    Get.put(TestController());
    // Get.lazyPut(() => Crud(), fenix: true);
    // Get.lazyPut(() => TestController(), fenix: true);
  }
}



// "مش لازم استخدمها طلما انا هستخدم ال جت اكس باكدج الروت كامل لانه بتعمل ديليت للمعلومات مش بتحفظها "