class UserConnectionResponse {
  final UserConnectionData? data;
  final String? message;
  final dynamic error;
  final int? statusCode;

  UserConnectionResponse({
    this.data,
    this.message,
    this.error,
    this.statusCode,
  });

  factory UserConnectionResponse.fromJson(Map<String, dynamic> json) {
    return UserConnectionResponse(
      data: json['data'] != null
          ? UserConnectionData.fromJson(json['data'])
          : null,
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

class UserConnectionData {
  final int? id;
  final int? requesterId;
  final int? receiverId;
  final int? statusId;
  final DateTime? createdAt;
  final bool? status;
  final DateTime? updatedAt;

  UserConnectionData({
    this.id,
    this.requesterId,
    this.receiverId,
    this.statusId,
    this.createdAt,
    this.status,
    this.updatedAt,
  });

  factory UserConnectionData.fromJson(Map<String, dynamic> json) {
    return UserConnectionData(
      id: json['id'] as int?,
      requesterId: json['requester_id'] as int?,
      receiverId: json['receiver_id'] as int?,
      statusId: json['status_id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      status: json['status'] as bool?,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'requester_id': requesterId,
      'receiver_id': receiverId,
      'status_id': statusId,
      'created_at': createdAt?.toIso8601String(),
      'status': status,
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
