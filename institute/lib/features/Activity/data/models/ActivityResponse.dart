
import 'dart:convert';

import 'ActivityData.dart';

ActivityResponse activityResponseFromJson(String str) => ActivityResponse.fromJson(json.decode(str));
String activityResponseToJson(ActivityResponse data) => json.encode(data.toJson());
class ActivityResponse {
  ActivityResponse({
      ActivityData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}
  ActivityResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? ActivityData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  ActivityData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  ActivityData? get data => _data;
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