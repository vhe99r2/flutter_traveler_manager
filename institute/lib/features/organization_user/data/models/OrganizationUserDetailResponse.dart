import 'package:flutter/foundation.dart';

@immutable
class OrganizationUserDetailResponse {
  final OrganizationUserDetaildata? data;
  final String message;
  final dynamic error;
  final int statusCode;

  const OrganizationUserDetailResponse({
    required this.data,
    required this.message,
    required this.error,
    required this.statusCode,
  });

  factory OrganizationUserDetailResponse.fromJson(Map<String, dynamic> json) {
    return OrganizationUserDetailResponse(
      data: OrganizationUserDetaildata.fromJson(json['data']),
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
class OrganizationUserDetaildata {
  final int id;
  final String? name;
  final String? description;
  final List<ModuleUser>? moduleUsers;
  final String? message;
  final int? statusCode;

  const OrganizationUserDetaildata({
    required this.id,
    required this.name,
    required this.description,
    required this.moduleUsers,
    required this.message,
    required this.statusCode,
  });

  factory OrganizationUserDetaildata.fromJson(Map<String, dynamic> json) {
    return OrganizationUserDetaildata(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      moduleUsers: (json['module_Users'] as List)
          .map((item) => ModuleUser.fromJson(item))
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
        'module_Users': moduleUsers?.map((item) => item.toJson()).toList(),
      },
      'message': message,
      'statusCode': statusCode,
    };
  }
}

@immutable
class ModuleUser {
  final int adminModuleId;
  final String module;
  final bool read;
  final bool edit;
  final bool write;
  final bool delete;

  const ModuleUser({
    required this.adminModuleId,
    required this.module,
    required this.read,
    required this.edit,
    required this.write,
    required this.delete,
  });

  factory ModuleUser.fromJson(Map<String, dynamic> json) {
    return ModuleUser(
      adminModuleId: json['admin_module_id'],
      module: json['module'],
      read: json['read'],
      edit: json['edit'],
      write: json['write'],
      delete: json['delete'],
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
    };
  }
}
