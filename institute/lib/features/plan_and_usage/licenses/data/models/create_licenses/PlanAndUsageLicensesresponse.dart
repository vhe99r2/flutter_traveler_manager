import '../PlanAndUsageLicensesDataItems.dart';
import 'dart:convert';

CreatePlanAndUsageLicensesResponse createPlanAndUsageLicensesResponseFromJson(
        String str) =>
    CreatePlanAndUsageLicensesResponse.fromJson(json.decode(str));
String createPlanAndUsageLicensesResponseToJson(
        CreatePlanAndUsageLicensesResponse data) =>
    json.encode(data.toJson());

class CreatePlanAndUsageLicensesResponse {
  CreatePlanAndUsageLicensesResponse({
    PlanAndUsageLicensesDataItems? data,
    String? message,
    String? error,
    num? statusCode,
  }) {
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  CreatePlanAndUsageLicensesResponse.fromJson(dynamic json) {
    _data = json['data'] != null
        ? PlanAndUsageLicensesDataItems.fromJson(json['data'])
        : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  PlanAndUsageLicensesDataItems? _data;
  String? _message;
  String? _error;
  num? _statusCode;

  PlanAndUsageLicensesDataItems? get data => _data;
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
