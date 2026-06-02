import 'dart:convert';

CheckSiteNameResponse checkSiteNameResponseFromJson(String str) => CheckSiteNameResponse.fromJson(json.decode(str));
String checkSiteNameResponseToJson(CheckSiteNameResponse data) => json.encode(data.toJson());
class CheckSiteNameResponse {
  CheckSiteNameResponse({
      num? statusCode, 
      String? error, 
      dynamic data, 
      String? message,}){
    _statusCode = statusCode;
    _error = error;
    _data = data;
    _message = message;
}

  CheckSiteNameResponse.fromJson(dynamic json) {
    _statusCode = json['statusCode'];
    _error = json['error'];
    _data = json['data'];
    _message = json['message'];
  }
  num? _statusCode;
  String? _error;
  dynamic _data;
  String? _message;

  num? get statusCode => _statusCode;
  String? get error => _error;
  dynamic get data => _data;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['statusCode'] = _statusCode;
    map['error'] = _error;
    map['data'] = _data;
    map['message'] = _message;
    return map;
  }

}