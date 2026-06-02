
import 'Meta.dart';
import 'OrganizationRoleDataItems.dart';

/// items : [{"name":"test 3","description":"jvvj","id":10,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]},{"name":"ravi","description":"gi hi","id":11,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":4,"name":"Non Admin","description":null}}]},{"name":"Test34","description":"hh","id":12,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]},{"name":"coordinator","description":"hdj","id":13,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]}]
/// meta : {"totalItems":4,"totalPages":1,"currentPage":1}

class OrganizationRoleData {
  OrganizationRoleData({
      List<OrganizationRoleDataItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  OrganizationRoleData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(OrganizationRoleDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<OrganizationRoleDataItems>? _items;
  Meta? _meta;
  OrganizationRoleData copyWith({  List<OrganizationRoleDataItems>? items,
  Meta? meta,
}) => OrganizationRoleData(  items: items ?? _items,
  meta: meta ?? _meta,
);
  List<OrganizationRoleDataItems>? get items => _items;
  Meta? get meta => _meta;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_items != null) {
      map['items'] = _items?.map((v) => v.toJson()).toList();
    }
    if (_meta != null) {
      map['meta'] = _meta?.toJson();
    }
    return map;
  }

}