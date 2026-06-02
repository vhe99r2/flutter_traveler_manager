import 'dart:convert';

import 'VerifyOtpData.dart';

VerifyOtpOrganizationResponse verifyOtpOrganizationResponseFromJson(
        String str) =>
    VerifyOtpOrganizationResponse.fromJson(json.decode(str));

String verifyOtpOrganizationResponseToJson(
        VerifyOtpOrganizationResponse data) =>
    json.encode(data.toJson());

class VerifyOtpOrganizationResponse {
  VerifyOtpOrganizationResponse({
    VerifyOtpData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  VerifyOtpOrganizationResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? VerifyOtpData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }

  VerifyOtpData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  VerifyOtpData? get data => _data;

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
