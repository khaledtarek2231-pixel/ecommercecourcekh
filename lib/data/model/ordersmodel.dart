class OrdersModel {
  int? ordersId;
  int? ordersUserid;
  int? ordersAddress;
  int? ordersType;
  int? ordersPaymentmethod;
  int? ordersPrice;
  int? orderTotalprice;
  int? ordersDeliveryprice;
  int? ordersCoupon;
  int? ordersRate;
  String? ordersNote;
  int? orderStatus;
  String? ordersDatetime;
  int? addressId;
  int? addressUsersid;
  String? addressName;
  String? addressCity;
  String? addressStreet;
  double? addressLat;
  double? addressLang;

  OrdersModel(
      {this.ordersId,
      this.ordersUserid,
      this.ordersAddress,
      this.ordersType,
      this.ordersPaymentmethod,
      this.ordersPrice,
      this.orderTotalprice,
      this.ordersDeliveryprice,
      this.ordersCoupon,
      this.ordersRate,
      this.ordersNote,
      this.orderStatus,
      this.ordersDatetime,
      this.addressId,
      this.addressUsersid,
      this.addressName,
      this.addressCity,
      this.addressStreet,
      this.addressLat,
      this.addressLang});

  OrdersModel.fromJson(Map<String, dynamic> json) {
    ordersId = json['orders_id'];
    ordersUserid = json['orders_userid'];
    ordersAddress = json['orders_address'];
    ordersType = json['orders_type'];
    ordersPaymentmethod = json['orders_paymentmethod'];
    ordersPrice = json['orders_price'];
    orderTotalprice = json['order_totalprice'];
    ordersDeliveryprice = json['orders_deliveryprice'];
    ordersCoupon = json['orders_coupon'];
    ordersRate = json['orders_rate'];
    ordersNote = json['orders_note'];
    orderStatus = json['order_status'];
    ordersDatetime = json['orders_datetime'];
    addressId = json['address_id'];
    addressUsersid = json['address_usersid'];
    addressName = json['address_name'];
    addressCity = json['address_city'];
    addressStreet = json['address_street'];
    addressLat = json['address_lat'];
    addressLang = json['address_lang'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['orders_id'] = this.ordersId;
    data['orders_userid'] = this.ordersUserid;
    data['orders_address'] = this.ordersAddress;
    data['orders_type'] = this.ordersType;
    data['orders_paymentmethod'] = this.ordersPaymentmethod;
    data['orders_price'] = this.ordersPrice;
    data['order_totalprice'] = this.orderTotalprice;
    data['orders_deliveryprice'] = this.ordersDeliveryprice;
    data['orders_coupon'] = this.ordersCoupon;
    data['orders_rate'] = this.ordersRate;
    data['orders_note'] = this.ordersNote;
    data['order_status'] = this.orderStatus;
    data['orders_datetime'] = this.ordersDatetime;
    data['address_id'] = this.addressId;
    data['address_usersid'] = this.addressUsersid;
    data['address_name'] = this.addressName;
    data['address_city'] = this.addressCity;
    data['address_street'] = this.addressStreet;
    data['address_lat'] = this.addressLat;
    data['address_lang'] = this.addressLang;
    return data;
  }
}
