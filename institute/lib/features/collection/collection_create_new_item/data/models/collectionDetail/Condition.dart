import 'dart:convert';

Condition conditionFromJson(String str) => Condition.fromJson(json.decode(str));
String conditionToJson(Condition data) => json.encode(data.toJson());
class Condition {
  Condition({
      num? id, 
      String? name, 
      num? organizationDetailId, 
      num? createdBy, 
      bool? status, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _name = name;
    _organizationDetailId = organizationDetailId;
    _createdBy = createdBy;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  Condition.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _organizationDetailId = json['organization_detail_id'];
    _createdBy = json['created_by'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _name;
  num? _organizationDetailId;
  num? _createdBy;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get name => _name;
  num? get organizationDetailId => _organizationDetailId;
  num? get createdBy => _createdBy;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['organization_detail_id'] = _organizationDetailId;
    map['created_by'] = _createdBy;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}