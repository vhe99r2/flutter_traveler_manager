class ConnectionResponse {
  final ConnectionData? data;
  final String? message;
  final dynamic error;
  final int? statusCode;

  ConnectionResponse({
    this.data,
    this.message,
    this.error,
    this.statusCode,
  });

  factory ConnectionResponse.fromJson(Map<String, dynamic> json) {
    return ConnectionResponse(
      data: json['data'] != null ? ConnectionData.fromJson(json['data']) : null,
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

class ConnectionData {
  final int? id;
  final int? requesterId;
  final int? receiverId;
  final int? statusId;
  final DateTime? createdAt;
  final bool? status;
  final DateTime? updatedAt;

  ConnectionData({
    this.id,
    this.requesterId,
    this.receiverId,
    this.statusId,
    this.createdAt,
    this.status,
    this.updatedAt,
  });

  factory ConnectionData.fromJson(Map<String, dynamic> json) {
    return ConnectionData(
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
