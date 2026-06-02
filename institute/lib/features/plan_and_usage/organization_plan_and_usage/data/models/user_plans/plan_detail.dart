/// id : 1
/// size : 1024
/// plan_details : "1024 GB data storage \n data import \n Organization Dashboard \n 1 User License"
/// monthly_features : "Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)"
/// price : null
/// currency : null
/// created_at : "2025-01-24T06:11:39.134Z"
/// updated_at : "2025-01-24T06:11:39.134Z"
/// status : true

class PlanDetail {
  PlanDetail({
      num? id, 
      num? size,
      String? name,
      String? planDetails,
      String? monthlyFeatures, 
      dynamic price, 
      dynamic currency, 
      String? createdAt, 
      String? updatedAt, 
      bool? status,}){
    _id = id;
    _size = size;
    _name=name;
    _planDetails = planDetails;
    _monthlyFeatures = monthlyFeatures;
    _price = price;
    _currency = currency;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _status = status;
}

  PlanDetail.fromJson(dynamic json) {
    _id = json['id'];
    _size = json['size'];
    _name=json['name'];
    _planDetails = json['plan_details'];
    _monthlyFeatures = json['monthly_features'];
    _price = json['price'];
    _currency = json['currency'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _status = json['status'];
  }
  num? _id;
  num? _size;
  String? _name;
  String? _planDetails;
  String? _monthlyFeatures;
  dynamic _price;
  dynamic _currency;
  String? _createdAt;
  String? _updatedAt;
  bool? _status;
  PlanDetail copyWith({  num? id,
  num? size,
    String? name,
  String? planDetails,
  String? monthlyFeatures,
  dynamic price,
  dynamic currency,
  String? createdAt,
  String? updatedAt,
  bool? status,
}) => PlanDetail(  id: id ?? _id,
  size: size ?? _size,
  name: name??_name,
  planDetails: planDetails ?? _planDetails,
  monthlyFeatures: monthlyFeatures ?? _monthlyFeatures,
  price: price ?? _price,
  currency: currency ?? _currency,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  status: status ?? _status,
);
  num? get id => _id;
  num? get size => _size;
  String? get name=>_name;
  String? get planDetails => _planDetails;
  String? get monthlyFeatures => _monthlyFeatures;
  dynamic get price => _price;
  dynamic get currency => _currency;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['size'] = _size;
    map['name']=_name;
    map['plan_details'] = _planDetails;
    map['monthly_features'] = _monthlyFeatures;
    map['price'] = _price;
    map['currency'] = _currency;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['status'] = _status;
    return map;
  }

}