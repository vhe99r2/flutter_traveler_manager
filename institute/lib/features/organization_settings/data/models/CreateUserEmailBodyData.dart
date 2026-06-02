import 'dart:convert';

CreateUserEmailBodyData dataFromJson(String str) => CreateUserEmailBodyData.fromJson(json.decode(str));
String dataToJson(CreateUserEmailBodyData data) => json.encode(data.toJson());
class CreateUserEmailBodyData {
  CreateUserEmailBodyData({
      num? id, 
      num? organizationDetailId, 
      String? emailBody, 
      num? createdBy, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _organizationDetailId = organizationDetailId;
    _emailBody = emailBody;
    _createdBy = createdBy;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  CreateUserEmailBodyData.fromJson(dynamic json) {
    _id = json['id'];
    _organizationDetailId = json['organization_detail_id'];
    _emailBody = json['email_body'];
    _createdBy = json['created_by'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  num? _organizationDetailId;
  String? _emailBody;
  num? _createdBy;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  num? get organizationDetailId => _organizationDetailId;
  String? get emailBody => _emailBody;
  num? get createdBy => _createdBy;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['organization_detail_id'] = _organizationDetailId;
    map['email_body'] = _emailBody;
    map['created_by'] = _createdBy;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}