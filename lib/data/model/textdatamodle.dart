class TextSettingModel {
  final int textsettingId;
  final String textsettingTitle;
  final String textsettingTitleAr;
  final String textsettingBody;
  final String textsettingBodyAr;
  final int textsettingDeliverytime;

  TextSettingModel({
    required this.textsettingId,
    required this.textsettingTitle,
    required this.textsettingTitleAr,
    required this.textsettingBody,
    required this.textsettingBodyAr,
    required this.textsettingDeliverytime,
  });

  // fromJson
  factory TextSettingModel.fromJson(Map<String, dynamic> json) {
    return TextSettingModel(
      textsettingId: json['textsetting_id'],
      textsettingTitle: json['textsetting_title'],
      textsettingTitleAr: json['textsetting_titleAr'],
      textsettingBody: json['textsetting_body'],
      textsettingBodyAr: json['textsetting_bodyAr'],
      textsettingDeliverytime: json['textsetting_deliverytime'],
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'textsetting_id': textsettingId,
      'textsetting_title': textsettingTitle,
      'textsetting_titleAr': textsettingTitleAr,
      'textsetting_body': textsettingBody,
      'textsetting_bodyAr': textsettingBodyAr,
      'textsetting_deliverytime': textsettingDeliverytime,
    };
  }
}
