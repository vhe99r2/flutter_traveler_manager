import 'OrganizationMemberRoles.dart';

/// organization_member_roles : {"id":1,"name":"Admin","description":"vhg"}

class RoleOfAdminPermissions {
  RoleOfAdminPermissions({
      OrganizationMemberRoles? organizationMemberRoles,}){
    _organizationMemberRoles = organizationMemberRoles;
}

  RoleOfAdminPermissions.fromJson(dynamic json) {
    _organizationMemberRoles = json['organization_member_roles'] != null ? OrganizationMemberRoles.fromJson(json['organization_member_roles']) : null;
  }
  OrganizationMemberRoles? _organizationMemberRoles;
RoleOfAdminPermissions copyWith({  OrganizationMemberRoles? organizationMemberRoles,
}) => RoleOfAdminPermissions(  organizationMemberRoles: organizationMemberRoles ?? _organizationMemberRoles,
);
  OrganizationMemberRoles? get organizationMemberRoles => _organizationMemberRoles;

  get id => null;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_organizationMemberRoles != null) {
      map['organization_member_roles'] = _organizationMemberRoles?.toJson();
    }
    return map;
  }

}