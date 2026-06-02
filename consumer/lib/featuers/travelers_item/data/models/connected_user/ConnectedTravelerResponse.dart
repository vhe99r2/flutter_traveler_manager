
import 'dart:convert';

import 'package:tmo/featuers/travelers_item/data/models/connected_user/ConnectedTravelerData.dart';

ConnectedTravelerResponse connnectedTravelerResponseFromJson(String str) => ConnectedTravelerResponse.fromJson(json.decode(str));
String connnectedTravelerResponseToJson(ConnectedTravelerResponse data) => json.encode(data.toJson());
class ConnectedTravelerResponse {
  ConnectedTravelerResponse({
      ConnectedTravelerData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  ConnectedTravelerResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? ConnectedTravelerData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  ConnectedTravelerData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  ConnectedTravelerData? get data => _data;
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