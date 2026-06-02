import 'dart:convert';

SubCollectionListDataItems itemsFromJson(String str) =>
    SubCollectionListDataItems.fromJson(json.decode(str));
String itemsToJson(SubCollectionListDataItems data) =>
    json.encode(data.toJson());

class SubCollectionListDataItems {
  SubCollectionListDataItems({
    num? id,
    String? subcollection,
    num? createdBy,
    num? organizationDetailId,
    int? organizationCollectionCount,
    bool? status,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _subcollection = subcollection;
    _createdBy = createdBy;
    _organizationDetailId = organizationDetailId;
    _organizationCollectionCount = organizationCollectionCount;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  SubCollectionListDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _subcollection = json['subcollection'];
    _createdBy = json['created_by'];
    _organizationDetailId = json['organization_detail_id'];
    _organizationCollectionCount = json['organization_collection_count'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _subcollection;
  num? _createdBy;
  num? _organizationDetailId;
  int? _organizationCollectionCount;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;

  setSubcollection(String subStr) {
    _subcollection = subStr;
  }

  num? get id => _id;
  String? get subcollection => _subcollection;
  num? get createdBy => _createdBy;
  num? get organizationDetailId => _organizationDetailId;
  int? get organizationCollectionCount => _organizationCollectionCount;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['subcollection'] = _subcollection;
    map['created_by'] = _createdBy;
    map['organization_detail_id'] = _organizationDetailId;
    map['organization_collection_count'] = organizationCollectionCount;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }
}
