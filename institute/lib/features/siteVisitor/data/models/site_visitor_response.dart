import 'package:tmo_institution/features/siteVisitor/data/models/site_visitor_item_data.dart';

import 'site_visitor_data.dart';

class SiteVisitorResponse {
  SiteVisitorResponse({
    SiteVisitorItemData? data,
    String? message,
    dynamic error,
    num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  SiteVisitorResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SiteVisitorItemData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SiteVisitorItemData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  SiteVisitorResponse copyWith({  SiteVisitorItemData? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) => SiteVisitorResponse(  data: data ?? _data,
    message: message ?? _message,
    error: error ?? _error,
    statusCode: statusCode ?? _statusCode,
  );
  SiteVisitorItemData? get data => _data;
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