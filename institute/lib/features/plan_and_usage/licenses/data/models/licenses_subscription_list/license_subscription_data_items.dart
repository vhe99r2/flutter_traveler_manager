/// id : 4
/// referenceName : "1 Additional License"
/// type : "AUTO_RENEWABLE_SUBSCRIPTION"
/// productId : "CC_AL_01"
/// price : "1000"
class LicenseSubscriptionDataItems {
  LicenseSubscriptionDataItems({
      num? id, 
      String? referenceName, 
      String? type, 
      String? productId,
      String? price,
      }){
    _id = id;
    _referenceName = referenceName;
    _type = type;
    _productId = productId;
    _price = price;
}

  LicenseSubscriptionDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _referenceName = json['referenceName'];
    _type = json['type'];
    _productId = json['productId'];
    _price = json['price'];
  }
  num? _id;
  String? _referenceName;
  String? _type;
  String? _productId;
  String? _price;
  LicenseSubscriptionDataItems copyWith({  num? id,
  String? referenceName,
  String? type,
  String? productId,
  String? price,
}) => LicenseSubscriptionDataItems(  id: id ?? _id,
  referenceName: referenceName ?? _referenceName,
  type: type ?? _type,
  productId: productId ?? _productId,
  price: price ?? _price,
);
  num? get id => _id;
  String? get referenceName => _referenceName;
  String? get type => _type;
  String? get productId => _productId;
  String? get price => _price;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['referenceName'] = _referenceName;
    map['type'] = _type;
    map['productId'] = _productId;
    map['price'] = _price;
    return map;
  }

}