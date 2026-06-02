import 'dart:convert';

CreateOrganizationUserResponse createOrganizationUserResponseFromJson(
        String str) =>
    CreateOrganizationUserResponse.fromJson(json.decode(str));
String createOrganizationUserResponseToJson(
        CreateOrganizationUserResponse data) =>
    json.encode(data.toJson());

class CreateOrganizationUserResponse {
  CreateOrganizationUserResponse({
    CreateOrganizationUserData? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateOrganizationUserResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? CreateOrganizationUserData.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CreateOrganizationUserData? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  CreateOrganizationUserData? get data => _data;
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

class CreateOrganizationUserData {
  final int id;
  final String firstName;
  final String lastName;
  final int userId;
  final String? contactCountryCode;
  final String? contactNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int organizationDetailId;
  final int? phoneId;
  final int? duoId;
  final String? profileImage;
  final String? bannerImage;
  final int roleOfAdmin;
  final String? startDate;
  final String? endDate;
  final bool status;
  final int organizationMemberRoleId;

  const CreateOrganizationUserData({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.userId,
    this.contactCountryCode,
    this.contactNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.organizationDetailId,
    this.phoneId,
    this.duoId,
    this.profileImage,
    this.bannerImage,
    required this.roleOfAdmin,
    this.startDate,
    this.endDate,
    required this.status,
    required this.organizationMemberRoleId,
  });

  factory CreateOrganizationUserData.fromJson(Map<String, dynamic> json) {
    return CreateOrganizationUserData(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      userId: json['user_id'],
      contactCountryCode: json['contact_country_code'],
      contactNumber: json['contact_number'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      organizationDetailId: json['organization_detail_id'],
      phoneId: json['phone_id'],
      duoId: json['duo_id'],
      profileImage: json['profile_image'],
      bannerImage: json['bannerImage'],
      roleOfAdmin: json['role_of_admin'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      status: json['status'],
      organizationMemberRoleId: json['organization_member_role_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'id': id,
        'first_name': firstName,
        'last_name': lastName,
        'user_id': userId,
        'contact_country_code': contactCountryCode,
        'contact_number': contactNumber,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'organization_detail_id': organizationDetailId,
        'phone_id': phoneId,
        'duo_id': duoId,
        'profile_image': profileImage,
        'bannerImage': bannerImage,
        'role_of_admin': roleOfAdmin,
        'start_date': startDate,
        'end_date': endDate,
        'status': status,
        'organization_member_role_id': organizationMemberRoleId,
      },
    };
  }
}
