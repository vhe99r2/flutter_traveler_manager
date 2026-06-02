/// ticketId : 129
/// siteId : 396
/// productId : "T_INDOOR_02"
/// paymentStatus : "success"
/// environment : "Sandbox"

class VerifyPaymentData {
  VerifyPaymentData({
      num? ticketId, 
      num? siteId, 
      String? productId, 
      String? paymentStatus, 
      String? environment,}){
    _ticketId = ticketId;
    _siteId = siteId;
    _productId = productId;
    _paymentStatus = paymentStatus;
    _environment = environment;
}

  VerifyPaymentData.fromJson(dynamic json) {
    _ticketId = json['ticketId'];
    _siteId = json['siteId'];
    _productId = json['productId'];
    _paymentStatus = json['paymentStatus'];
    _environment = json['environment'];
  }
  num? _ticketId;
  num? _siteId;
  String? _productId;
  String? _paymentStatus;
  String? _environment;
VerifyPaymentData copyWith({  num? ticketId,
  num? siteId,
  String? productId,
  String? paymentStatus,
  String? environment,
}) => VerifyPaymentData(  ticketId: ticketId ?? _ticketId,
  siteId: siteId ?? _siteId,
  productId: productId ?? _productId,
  paymentStatus: paymentStatus ?? _paymentStatus,
  environment: environment ?? _environment,
);
  num? get ticketId => _ticketId;
  num? get siteId => _siteId;
  String? get productId => _productId;
  String? get paymentStatus => _paymentStatus;
  String? get environment => _environment;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ticketId'] = _ticketId;
    map['siteId'] = _siteId;
    map['productId'] = _productId;
    map['paymentStatus'] = _paymentStatus;
    map['environment'] = _environment;
    return map;
  }

}