

import 'dart:convert';

CreateOrganizationRoleResponse createOrganizationRoleResponseFromJson(
        String str) =>
    CreateOrganizationRoleResponse.fromJson(json.decode(str));
String createOrganizationRoleResponseToJson(
        CreateOrganizationRoleResponse data) =>
    json.encode(data.toJson());

class CreateOrganizationRoleResponse {
  CreateOrganizationRoleResponse({
    OrganizationRoleItem? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateOrganizationRoleResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? OrganizationRoleItem.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationRoleItem? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  OrganizationRoleItem? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }
}

class OrganizationRoleItem {
  final int id;
  final String name;
  final bool status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<RoleOfAdminPermission>? roleOfAdminPermissions;

  const OrganizationRoleItem({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.roleOfAdminPermissions,
  });

  factory OrganizationRoleItem.fromJson(dynamic json) {
    return OrganizationRoleItem(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      roleOfAdminPermissions: json['RoleOfAdminPermissions'] != null
          ? (json['RoleOfAdminPermissions'] as List)
          .map((e) => RoleOfAdminPermission.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'RoleOfAdminPermissions': roleOfAdminPermissions?.map((e) => e.toJson()).toList(),
    };
  }
}

class RoleOfAdminPermission {
  final int id;
  final int organizationMemberRoleId;
  final int roleOfAdminId;
  final bool status;
  final OrganizationMemberRole organizationMemberRole;

  const RoleOfAdminPermission({
    required this.id,
    required this.organizationMemberRoleId,
    required this.roleOfAdminId,
    required this.status,
    required this.organizationMemberRole,
  });

  factory RoleOfAdminPermission.fromJson(Map<String, dynamic> json) {
    return RoleOfAdminPermission(
      id: json['id'],
      organizationMemberRoleId: json['organization_member_role_id'],
      roleOfAdminId: json['role_of_admin_id'],
      status: json['status'],
      organizationMemberRole: OrganizationMemberRole.fromJson(json['organization_member_roles']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'organization_member_role_id': organizationMemberRoleId,
      'role_of_admin_id': roleOfAdminId,
      'status': status,
      'organization_member_roles': organizationMemberRole.toJson(),
    };
  }
}

class OrganizationMemberRole {
  final int id;
  final String name;
  final bool read;
  final bool write;
  final bool edit;
  final bool delete;
  final String? description;
  final bool status;

  const OrganizationMemberRole({
    required this.id,
    required this.name,
    required this.read,
    required this.write,
    required this.edit,
    required this.delete,
    this.description,
    required this.status,
  });

  factory OrganizationMemberRole.fromJson(Map<String, dynamic> json) {
    return OrganizationMemberRole(
      id: json['id'],
      name: json['name'],
      read: json['read'],
      write: json['write'],
      edit: json['edit'],
      delete: json['delete'],
      description: json['description'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'read': read,
      'write': write,
      'edit': edit,
      'delete': delete,
      'description': description,
      'status': status,
    };
  }
}