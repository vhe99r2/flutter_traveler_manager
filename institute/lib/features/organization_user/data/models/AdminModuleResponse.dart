class AdminModuleResponse {
  List<AdminModule>? data;
  String? message;
  dynamic error;
  int? statusCode;

  AdminModuleResponse({this.data, this.message, this.error, this.statusCode});

  factory AdminModuleResponse.fromJson(Map<String, dynamic> json) {
    return AdminModuleResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => AdminModule.fromJson(item))
          .toList(),
      message: json['message'],
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((item) => item.toJson()).toList(),
      'message': message,
      'error': error,
      'statusCode': statusCode,
    };
  }
}

class AdminModule {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;
  bool? status;

  AdminModule(
      {this.id, this.name, this.createdAt, this.updatedAt, this.status});

  factory AdminModule.fromJson(Map<String, dynamic> json) {
    return AdminModule(
      id: json['id'],
      name: json['name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'status': status,
    };
  }
}
