import 'dart:convert';

CollectionAcquisitionDataItems itemsFromJson(String str) =>
    CollectionAcquisitionDataItems.fromJson(json.decode(str));
String itemsToJson(CollectionAcquisitionDataItems data) =>
    json.encode(data.toJson());

class CollectionAcquisitionDataItems {
  CollectionAcquisitionDataItems({
    num? id,
    String? name,
    num? createdBy,
    num? organizationDetailId,
    bool? status,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _name = name;
    _createdBy = createdBy;
    _organizationDetailId = organizationDetailId;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  CollectionAcquisitionDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _createdBy = json['created_by'];
    _organizationDetailId = json['organization_detail_id'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _name;
  num? _createdBy;
  num? _organizationDetailId;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get name => _name;
  num? get createdBy => _createdBy;
  num? get organizationDetailId => _organizationDetailId;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['created_by'] = _createdBy;
    map['organization_detail_id'] = _organizationDetailId;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }
}
