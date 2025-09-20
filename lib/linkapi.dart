class AppLink {
  // static const String server = "https://khaled.lovestoblog.com/ecommerce";
  static const String server = "https://10.0.2.2/ecommerce";
  // static const String server = "https://192.168.0.92/ecommerce";
  static const String imagesstatec = "https://10.0.2.2/ecommerce/upload";
  static const String imagescategores = "$imagesstatec/categories";
  static const String imagesitems = "$imagesstatec/items";
  static const String paymentcard = "$imagesstatec/paymentcard/paymentcard.jpg";

  static const String test = "$server/test.php";
  static const String offers = "$server/offers.php";
  static const String notification = "$server/notification.php";

  // =============================Auth==================================
  static const String signup = "$server/auth/signup.php";
  static const String loagin = "$server/auth/loagin.php";
  static const String verifycode = "$server/auth/verifycode.php";
  static const String resend = "$server/auth/resend.php";
  // =============================ForgetPassword==================================

  static const String checkEmail = "$server/forgetpassword/checkemail.php";
  static const String verifypas = "$server/forgetpassword/verifyepass.php";
  static const String restpassword = "$server/forgetpassword/resetpassword.php";

  // =====================<<<<<Home>>>==================================
  static const String homepage = "$server/home.php";
  static const String items = "$server/items/items.php";
  static const String ratingitems = "$server/items/ratingitems.php";
  static const String search = "$server/items/search.php";

  // =====================<<<<<Favorite>>>==================================
  static const String addfav = "$server/favoritee/add.php";
  static const String removefav = "$server/favoritee/remove.php";
  static const String myfvorite = "$server/favoritee/view.php";
  static const String deletefromfav = "$server/favoritee/deleteffavorite.php";

  // =====================<<<<<Cart>>>==================================
  static const String cartview = "$server/cart/view.php";
  static const String addcart = "$server/cart/add.php";
  static const String deletecart = "$server/cart/delete.php";
  static const String itemscount = "$server/cart/itemscount.php";
  static const String itemsprice = "$server/cart/itemsprice.php";
  // =====================<<<<<Address>>>==================================
  static const String addressview = "$server/address/view.php";
  static const String addaddress = "$server/address/add.php";
  static const String deleteaddress = "$server/address/delete.php";
  // =====================<<<<<Coupon>>>==================================
  static const String coupon = "$server/coupon/chieckcoupon.php";
  // =====================<<<<<CheckOutOrders>>>==================================
  static const String checkoutorders = "$server/orders/checkoutorders.php";
  static const String pendingOrders = "$server/orders/pending.php";
  static const String archiveOrders = "$server/orders/archive.php";
  static const String detailsOrders = "$server/orders/details.php";
  static const String deleteOrders = "$server/orders/deleteOrder.php";
  static const String rateOrders = "$server/orders/rating_orders.php";
  // =====================<<<<<CheckOutOrders>>>==================================
}
