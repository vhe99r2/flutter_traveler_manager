import 'dart:convert';

CollectionMoveThisItemDataItems itemsFromJson(String str) =>
    CollectionMoveThisItemDataItems.fromJson(json.decode(str));
String itemsToJson(CollectionMoveThisItemDataItems data) =>
    json.encode(data.toJson());

class CollectionMoveThisItemDataItems {
  CollectionMoveThisItemDataItems({
    num? id,
    String? name,
    String? statusType,
    String? createdAt,
    String? updatedAt,
  }) {
    _id = id;
    _name = name;
    _statusType = statusType;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
  }

  CollectionMoveThisItemDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _statusType = json['status_type'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _name;
  String? _statusType;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get name => _name;
  String? get statusType => _statusType;
  set setStatusType(String? value) {
    _statusType = value;
  }

  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status_type'] = _statusType;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }
}
