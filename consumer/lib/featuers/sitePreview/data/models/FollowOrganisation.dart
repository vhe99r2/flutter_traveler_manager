class FollowOrganizationResponse {
  final FollowOrganizationData data;
  final String message;
  final dynamic error;
  final int statusCode;

  FollowOrganizationResponse({
    required this.data,
    required this.message,
    this.error,
    required this.statusCode,
  });

  factory FollowOrganizationResponse.fromJson(Map<String, dynamic> json) {
    return FollowOrganizationResponse(
      data: FollowOrganizationData.fromJson(json['data']),
      message: json['message'] ?? '',
      error: json['error'],
      statusCode: json['statusCode'] ?? 0,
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

class FollowOrganizationData {
  final int id;
  final int userId;
  final int organizationDetailId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool status;

  FollowOrganizationData({
    required this.id,
    required this.userId,
    required this.organizationDetailId,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
  });

  factory FollowOrganizationData.fromJson(Map<String, dynamic> json) {
    return FollowOrganizationData(
      id: json['id'],
      userId: json['user_id'],
      organizationDetailId: json['organization_detail_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'organization_detail_id': organizationDetailId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'status': status,
    };
  }
}
