import 'dart:convert';

CollectionSizeItems itemsFromJson(String str) => CollectionSizeItems.fromJson(json.decode(str));
String itemsToJson(CollectionSizeItems data) => json.encode(data.toJson());
class CollectionSizeItems {
  CollectionSizeItems({
      num? id, 
      String? name, 
      bool? status, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _name = name;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  CollectionSizeItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _name;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get name => _name;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}