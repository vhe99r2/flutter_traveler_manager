import 'dart:convert';

CreateSourceContactEntityResponse createSourceContactEntityResponseFromJson(
        String str) =>
    CreateSourceContactEntityResponse.fromJson(json.decode(str));
String createSourceContactEntityResponseToJson(
        CreateSourceContactEntityResponse data) =>
    json.encode(data.toJson());

class CreateSourceContactEntityResponse {
  CreateSourceContactEntityResponse({
    dynamic data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreateSourceContactEntityResponse.fromJson(dynamic json) {
    _data = json['data'];
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  dynamic _data;
  String? _message;
  String? _error;
  num? _statusCode;

  dynamic get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['data'] = _data;
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }
}
