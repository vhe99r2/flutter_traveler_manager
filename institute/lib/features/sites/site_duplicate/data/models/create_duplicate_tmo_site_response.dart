


import 'package:tmo_institution/features/sites/site_duplicate/data/models/create_duplicate_site_data.dart';

import '../../../site_item/data/models/TmoSiteDataItems.dart';

/// data : {"id":370,"photo_album_name":"SitetestRégionlevel","album_location":2,"organization_viewer":1}
/// message : "Duplicate Tmo Site created"
/// error : null
/// statusCode : 200

class CreateDuplicateTmoSiteResponse{
  CreateDuplicateTmoSiteResponse({
    CreateDuplicateSiteData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  CreateDuplicateTmoSiteResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? CreateDuplicateSiteData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  CreateDuplicateSiteData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  CreateDuplicateTmoSiteResponse copyWith({  CreateDuplicateSiteData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => CreateDuplicateTmoSiteResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  CreateDuplicateSiteData? get data => _data;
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