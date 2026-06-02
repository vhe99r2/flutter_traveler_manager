
import 'package:tmo/featuers/explore/data/models/language_option/available_site_options_data.dart';

import 'language_options_data.dart';

/// data : [{"siteId":396,"id":1,"name":"English"},{"siteId":404,"id":3,"name":"Hindi"}]
/// message : "Available purchase options reterived successfully"
/// error : null
/// statusCode : 200

class LanguageOptionsResponse {
  LanguageOptionsResponse({
    AvailableSiteOptionsData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  LanguageOptionsResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? AvailableSiteOptionsData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  AvailableSiteOptionsData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  LanguageOptionsResponse copyWith({  AvailableSiteOptionsData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => LanguageOptionsResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  AvailableSiteOptionsData? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data;
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}