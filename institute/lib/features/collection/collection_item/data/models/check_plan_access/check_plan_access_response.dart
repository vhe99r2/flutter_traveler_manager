
import 'dart:convert';
import 'check_plan_access_data.dart';

CheckPlanAccessResponse checkPlanAccessResponseFromJson(String str) => CheckPlanAccessResponse.fromJson(json.decode(str));
String checkPlanAccessResponseToJson(CheckPlanAccessResponse data) => json.encode(data.toJson());
class CheckPlanAccessResponse {
  CheckPlanAccessResponse({
    CheckPlanAccessData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CheckPlanAccessResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CheckPlanAccessData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CheckPlanAccessData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  CheckPlanAccessData? get data => _data;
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