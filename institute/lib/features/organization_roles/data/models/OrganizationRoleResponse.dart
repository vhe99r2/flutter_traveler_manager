import 'new/OrganizationRoleData.dart';

class OrganizationRoleResponse {
  OrganizationRoleResponse({
    OrganizationRoleData? data,
    String? message,
    dynamic error,
    num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  OrganizationRoleResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? OrganizationRoleData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationRoleData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  OrganizationRoleResponse copyWith({  OrganizationRoleData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) => OrganizationRoleResponse(  data: data ?? _data,
    message: message ?? _message,
    error: error ?? _error,
    statusCode: statusCode ?? _statusCode,
  );
  OrganizationRoleData? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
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