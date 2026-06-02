import 'package:tmo_institution/features/organization_roles/data/models/new/OrganizationRoleDataItems.dart';

class SingleOrganizationUserResponse {
  final OrganizationUserItemDetail data;
  final String? message;
  final dynamic error;
  final int? statusCode;

  const SingleOrganizationUserResponse({
    required this.data,
    this.message,
    this.error,
    this.statusCode,
  });

  factory SingleOrganizationUserResponse.fromJson(Map<String, dynamic> json) {
    return SingleOrganizationUserResponse(
      data: OrganizationUserItemDetail.fromJson(json['data']),
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}
class OrganizationUserItemDetail {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? contactNumber;
  final String? contactCountryCode;
  final String? startDate;
  final String? endDate;
  final String? lastEmailSent;
  final User? user;
  final bool? status;
  final OrganizationRoleDataItems? organizationMemberRoles;


  const OrganizationUserItemDetail({
    this.id,
    this.firstName,
    this.lastName,
    this.contactNumber,
    this.contactCountryCode,
    this.startDate,
    this.endDate,
    this.lastEmailSent,
    this.user,
    this.status,
    this.organizationMemberRoles,
  });

  factory OrganizationUserItemDetail.fromJson(Map<String, dynamic> json) {
    return OrganizationUserItemDetail(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      contactNumber: json['contact_number']?.toString(),
      contactCountryCode: json['contact_country_code']?.toString(),
      startDate: json['start_date'],
      endDate: json['end_date'],
      lastEmailSent: json['last_email_sent'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      status: json['status'],
      organizationMemberRoles: json['roleOfAdmin'] != null
          ? OrganizationRoleDataItems.fromJson(json['roleOfAdmin'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'contact_number': contactNumber,
      'contact_country_code': contactCountryCode,
      'start_date': startDate,
      'end_date': endDate,
      'last_email_sent':lastEmailSent,
      'user': user?.toJson(),
      'status': status,
      'roleOfAdmin':organizationMemberRoles?.toJson(),
    };
  }
}
class User {
  final int? id;
  final String? email;
  final bool? status;

  const User({
    this.id,
    this.email,
    this.status,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'status': status,
    };
  }
}
class OrganizationMemberRole {
  final int? id;
  final String? name;
  final bool? read;
  final bool? write;
  final bool? edit;
  final bool? delete;
  final String? description;
  final int? createdBy;
  final String? createdAt;
  final String? updatedAt;
  final bool? status;
  final List<OrganizationPermissionSet>? organizationPermissionSets;

  const OrganizationMemberRole({
    this.id,
    this.name,
    this.read,
    this.write,
    this.edit,
    this.delete,
    this.description,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.organizationPermissionSets,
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
      createdBy: json['created_by'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      status: json['status'],
      organizationPermissionSets: (json['OrganizationPermissionSets'] as List?)
          ?.map((e) => OrganizationPermissionSet.fromJson(e))
          .toList(),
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
      'created_by': createdBy,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'status': status,
      'OrganizationPermissionSets': organizationPermissionSets
          ?.map((e) => e.toJson())
          .toList(),
    };
  }
}
class OrganizationPermissionSet {
  final int? id;
  final int? adminModuleId;
  final bool? read;
  final bool? write;
  final bool? edit;
  final bool? delete;
  final int? organizationRoleId;
  final int? createdBy;
  final int? updatedBy;
  final int? userId;

  const OrganizationPermissionSet({
    this.id,
    this.adminModuleId,
    this.read,
    this.write,
    this.edit,
    this.delete,
    this.organizationRoleId,
    this.createdBy,
    this.updatedBy,
    this.userId,
  });

  factory OrganizationPermissionSet.fromJson(Map<String, dynamic> json) {
    return OrganizationPermissionSet(
      id: json['id'],
      adminModuleId: json['admin_module_id'],
      read: json['read'],
      write: json['write'],
      edit: json['edit'],
      delete: json['delete'],
      organizationRoleId: json['organization_role_id'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'admin_module_id': adminModuleId,
      'read': read,
      'write': write,
      'edit': edit,
      'delete': delete,
      'organization_role_id': organizationRoleId,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'userId': userId,
    };
  }
}
class RoleOfAdmin {
  final int? id;
  final String? name;
  final String? description;
  final bool? status;
  final String? createdAt;
  final String? updatedAt;
  final int? createdById;

  const RoleOfAdmin({
    this.id,
    this.name,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.createdById,
  });

  factory RoleOfAdmin.fromJson(Map<String, dynamic> json) {
    return RoleOfAdmin(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdById: json['createdById'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'createdById': createdById,
    };
  }
}
