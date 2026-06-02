import 'package:flutter/foundation.dart';

@immutable
class OrganizationPermissionDetailResponse {
  final OrganizationPermissionDetaildata? data;
  final String message;
  final dynamic error;
  final int statusCode;

  const OrganizationPermissionDetailResponse({
    required this.data,
    required this.message,
    required this.error,
    required this.statusCode,
  });

  factory OrganizationPermissionDetailResponse.fromJson(
      Map<String, dynamic> json) {
    return OrganizationPermissionDetailResponse(
      data: OrganizationPermissionDetaildata.fromJson(json['data']),
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.toJson(),
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}

@immutable
class OrganizationPermissionDetaildata {
  final int id;
  final String? name;
  final String? description;
  final List<ModulePermission>? modulePermissions;
  final String? message;
  final int? statusCode;

  const OrganizationPermissionDetaildata({
    required this.id,
    required this.name,
    required this.description,
    required this.modulePermissions,
    required this.message,
    required this.statusCode,
  });

  factory OrganizationPermissionDetaildata.fromJson(Map<String, dynamic> json) {
    return OrganizationPermissionDetaildata(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      modulePermissions: (json['module_permissions'] as List)
          .map((item) => ModulePermission.fromJson(item))
          .toList(),
      message: json['message'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'id': id,
        'name': name,
        'description': description,
        'module_permissions':
            modulePermissions?.map((item) => item.toJson()).toList(),
      },
      'message': message,
      'statusCode': statusCode,
    };
  }
}

@immutable
class ModulePermission {
  final int adminModuleId;
  final String module;
   bool? read;
   bool? edit;
   bool? write;
   bool? delete;
   bool? import;
   bool? export;

   ModulePermission({
    required this.adminModuleId,
    required this.module,
    required this.read,
    required this.edit,
    required this.write,
    required this.delete,
    required this.import,
     required this.export
  });

  factory ModulePermission.fromJson(Map<String, dynamic> json) {
    return ModulePermission(
      adminModuleId: json['admin_module_id'],
      module: json['module'],
      read: json['read'],
      edit: json['edit'] as bool?,
      write: json['write'] as bool?,
      delete: json['delete'] as bool?,
      import: json['import'] as bool?,
      export: json['export'] as bool?,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'admin_module_id': adminModuleId,
      'module': module,
      'read': read,
      'edit': edit,
      'write': write,
      'delete': delete,
      'import':import,
      'export':export
    };
  }
}
