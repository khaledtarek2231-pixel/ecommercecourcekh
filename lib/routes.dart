import 'package:ecommercecourcekh/core/middelwaer/middelwaer.dart';
import 'package:ecommercecourcekh/view/notification.dart';
import 'package:ecommercecourcekh/view/screen/Itemsdetails.dart';
import 'package:ecommercecourcekh/view/screen/aboutUs.dart';
import 'package:ecommercecourcekh/view/screen/address/add_address.dart';
import 'package:ecommercecourcekh/view/screen/address/add_address_details.dart';
import 'package:ecommercecourcekh/view/screen/address/view_address.dart';
import 'package:ecommercecourcekh/view/screen/cart/cart.dart';
import 'package:ecommercecourcekh/view/screen/orders/archive.dart';
import 'package:ecommercecourcekh/view/screen/orders/checkout.dart';
import 'package:ecommercecourcekh/view/screen/forgetpasswordpage/forgetpassword.dart';
import 'package:ecommercecourcekh/view/screen/auth/login.dart';
import 'package:ecommercecourcekh/view/screen/forgetpasswordpage/resetpassword.dart';
import 'package:ecommercecourcekh/view/screen/auth/sginup.dart';
import 'package:ecommercecourcekh/view/screen/forgetpasswordpage/successreserpassword.dart';
import 'package:ecommercecourcekh/view/screen/auth/successsginup.dart';
import 'package:ecommercecourcekh/view/screen/forgetpasswordpage/verifycode.dart';
import 'package:ecommercecourcekh/view/screen/auth/verifycodesginup.dart';
import 'package:ecommercecourcekh/view/screen/homescreen.dart';
import 'package:ecommercecourcekh/view/screen/items.dart';
import 'package:ecommercecourcekh/view/screen/language.dart';
import 'package:ecommercecourcekh/view/screen/myfavorite.dart';
import 'package:ecommercecourcekh/view/screen/onboarding.dart';
import 'package:ecommercecourcekh/view/screen/orders/details.dart';
import 'package:ecommercecourcekh/view/screen/orders/pending.dart';
import 'package:ecommercecourcekh/view/screen/orders/tracinglocationstream.dart';
import 'package:get/get.dart';
import 'core/constant/routes.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(
      name: "/", page: () => const MyLanguage(), middlewares: [MyMiddelwaer()]),
  // GetPage(name: "/", page: () => const TestDataview()),

  GetPage(name: AppRoutes.login, page: () => const Login()),
  GetPage(name: AppRoutes.cart, page: () => const Cart()),
  GetPage(name: AppRoutes.checkOut, page: () => const CheckOutPage()),
  GetPage(name: AppRoutes.sginup, page: () => const SginUp()),
  GetPage(name: AppRoutes.successsgin, page: () => const SuccessSginup()),
  GetPage(name: AppRoutes.forGetPassword, page: () => const Forgetpassword()),
  GetPage(name: AppRoutes.verifycode, page: () => const Verifycode()),
  GetPage(
      name: AppRoutes.verifycodesginup, page: () => const VerifycodeSginUp()),
  GetPage(name: AppRoutes.resetpassword, page: () => const ResetPassword()),

  GetPage(
      name: AppRoutes.successresetpassword,
      page: () => const SuccessResetPassword()),
  GetPage(name: AppRoutes.onboarding, page: () => const OnBoarding()),
  GetPage(name: AppRoutes.homepage, page: () => const HomeScreen()),
  // GetPage(name: AppRoutes.homescreen, page: () => const HomeScreen()),
  GetPage(name: AppRoutes.items, page: () => const ItemsCategPage()),
  GetPage(name: AppRoutes.itemsdetails, page: () => const Itemsdetails()),
  GetPage(name: AppRoutes.myfavorite, page: () => const Myfavorite()),
  GetPage(name: AppRoutes.viewaddress, page: () => const ViewAddress()),
  GetPage(name: AppRoutes.addaddress, page: () => const AddAddress()),
  GetPage(
      name: AppRoutes.addressdetails, page: () => const AddAddressDetails()),
  GetPage(name: AppRoutes.pendingorders, page: () => const PendingOrders()),
  GetPage(name: AppRoutes.archiveorders, page: () => const ArchiveOrders()),
  GetPage(
      name: AppRoutes.tracingOrderToGetLocation,
      page: () => const TracingOrderToGetLocation()),

  GetPage(
      name: AppRoutes.detailsorder, page: () => const DetailsPendingOrders()),
  GetPage(name: AppRoutes.aboutus, page: () => const AbouUsPage()),
  GetPage(
      name: AppRoutes.notificationPage, page: () => const NotificationPage()),
];
