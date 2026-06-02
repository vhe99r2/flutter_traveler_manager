import 'dart:convert';

CreateBarcodeData dataFromJson(String str) => CreateBarcodeData.fromJson(json.decode(str));
String dataToJson(CreateBarcodeData data) => json.encode(data.toJson());
class CreateBarcodeData {
  CreateBarcodeData({
      num? id, 
      String? deeplink, 
      String? barcodeId, 
      String? barcodeLink, 
      num? createdBy, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _deeplink = deeplink;
    _barcodeId = barcodeId;
    _barcodeLink = barcodeLink;
    _createdBy = createdBy;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  CreateBarcodeData.fromJson(dynamic json) {
    _id = json['id'];
    _deeplink = json['deeplink'];
    _barcodeId = json['barcodeId'];
    _barcodeLink = json['barcode_link'];
    _createdBy = json['created_by'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _deeplink;
  String? _barcodeId;
  String? _barcodeLink;
  num? _createdBy;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get deeplink => _deeplink;
  String? get barcodeId => _barcodeId;
  String? get barcodeLink => _barcodeLink;
  num? get createdBy => _createdBy;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['deeplink'] = _deeplink;
    map['barcodeId'] = _barcodeId;
    map['barcode_link'] = _barcodeLink;
    map['created_by'] = _createdBy;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}