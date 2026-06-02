import 'package:flutter/foundation.dart';

@immutable
class OrganizationRoleDetailResponse {
  final OrganizationRoleDetailData? data;
  final String message;
  final dynamic error;
  final int statusCode;

  const OrganizationRoleDetailResponse({
    required this.data,
    required this.message,
    required this.error,
    required this.statusCode,
  });

  factory OrganizationRoleDetailResponse.fromJson(Map<String, dynamic> json) {
    return OrganizationRoleDetailResponse(
      data: OrganizationRoleDetailData.fromJson(json['data']),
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

class OrganizationRoleDetailData {
  final int id;
  final String name;
  final String description;
  final int permissionSetId;
  final String permissionSetName;

  OrganizationRoleDetailData({
    required this.id,
    required this.name,
    required this.description,
    required this.permissionSetId,
    required this.permissionSetName,
  });

  factory OrganizationRoleDetailData.fromJson(Map<String, dynamic> json) {
    return OrganizationRoleDetailData(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      permissionSetId: json['permissionSetId'],
      permissionSetName: json['permissionSetName'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'permissionSetId': permissionSetId,
      'permissionSetName': permissionSetName,
    };
  }
}
