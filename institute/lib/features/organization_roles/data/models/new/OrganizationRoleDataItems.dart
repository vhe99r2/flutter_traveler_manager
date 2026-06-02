import 'RoleOfAdminPermissions.dart';

/// name : "test 3"
/// description : "jvvj"
/// id : 10
/// RoleOfAdminPermissions : [{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]

class OrganizationRoleDataItems {
  OrganizationRoleDataItems({
      String? name, 
      String? description, 
      num? id, 
      List<RoleOfAdminPermissions>? roleOfAdminPermissions,}){
    _name = name;
    _description = description;
    _id = id;
    _roleOfAdminPermissions = roleOfAdminPermissions;
}

  OrganizationRoleDataItems.fromJson(dynamic json) {
    _name = json['name'];
    _description = json['description'];
    _id = json['id'];
    if (json['RoleOfAdminPermissions'] != null) {
      _roleOfAdminPermissions = [];
      json['RoleOfAdminPermissions'].forEach((v) {
        _roleOfAdminPermissions?.add(RoleOfAdminPermissions.fromJson(v));
      });
    }
  }
  String? _name;
  String? _description;
  num? _id;
  List<RoleOfAdminPermissions>? _roleOfAdminPermissions;
  OrganizationRoleDataItems copyWith({  String? name,
  String? description,
  num? id,
  List<RoleOfAdminPermissions>? roleOfAdminPermissions,
}) => OrganizationRoleDataItems(  name: name ?? _name,
  description: description ?? _description,
  id: id ?? _id,
  roleOfAdminPermissions: roleOfAdminPermissions ?? _roleOfAdminPermissions,
);
  String? get name => _name;
  String? get description => _description;
  num? get id => _id;
  List<RoleOfAdminPermissions>? get roleOfAdminPermissions => _roleOfAdminPermissions;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['description'] = _description;
    map['id'] = _id;
    if (_roleOfAdminPermissions != null) {
      map['RoleOfAdminPermissions'] = _roleOfAdminPermissions?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}