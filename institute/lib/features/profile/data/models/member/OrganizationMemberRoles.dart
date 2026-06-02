import 'dart:convert';

OrganizationMemberRoles organizationMemberRolesFromJson(String str) => OrganizationMemberRoles.fromJson(json.decode(str));
String organizationMemberRolesToJson(OrganizationMemberRoles data) => json.encode(data.toJson());
class OrganizationMemberRoles {
  OrganizationMemberRoles({
      num? id, 
      String? name, 
      bool? read, 
      bool? write, 
      bool? edit, 
      bool? delete, 
      num? createdBy, 
      String? createdAt, 
      String? updatedAt, 
      bool? status,}){
    _id = id;
    _name = name;
    _read = read;
    _write = write;
    _edit = edit;
    _delete = delete;
    _createdBy = createdBy;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _status = status;
}

  OrganizationMemberRoles.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _read = json['read'];
    _write = json['write'];
    _edit = json['edit'];
    _delete = json['delete'];
    _createdBy = json['created_by'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _status = json['status'];
  }
  num? _id;
  String? _name;
  bool? _read;
  bool? _write;
  bool? _edit;
  bool? _delete;
  num? _createdBy;
  String? _createdAt;
  String? _updatedAt;
  bool? _status;

  num? get id => _id;
  String? get name => _name;
  bool? get read => _read;
  bool? get write => _write;
  bool? get edit => _edit;
  bool? get delete => _delete;
  num? get createdBy => _createdBy;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['read'] = _read;
    map['write'] = _write;
    map['edit'] = _edit;
    map['delete'] = _delete;
    map['created_by'] = _createdBy;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['status'] = _status;
    return map;
  }

}