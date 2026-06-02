

import 'region_level_data.dart';

/// data : {"items":[{"id":1,"name":"City","status":true,"createdAt":"2025-04-17T05:04:06.852Z","updatedAt":"2025-04-17T05:04:06.852Z"},{"id":2,"name":"Country","status":true,"createdAt":"2025-04-17T06:14:13.582Z","updatedAt":"2025-04-17T06:14:13.582Z"},{"id":3,"name":"State/Province/Region","status":true,"createdAt":"2025-04-17T06:14:33.111Z","updatedAt":"2025-04-17T06:14:33.111Z"},{"id":4,"name":"Ward/District/Area","status":true,"createdAt":"2025-04-17T06:14:49.878Z","updatedAt":"2025-04-17T06:14:49.878Z"},{"id":5,"name":"Neighborhood/Suburb","status":true,"createdAt":"2025-04-17T06:15:19.233Z","updatedAt":"2025-04-17T06:15:19.233Z"},{"id":6,"name":"Colony/Borough","status":true,"createdAt":"2025-04-17T06:15:38.600Z","updatedAt":"2025-04-17T06:15:38.600Z"}],"meta":{"totalItems":6,"totalPages":1,"currentPage":1}}
/// message : "Region levels fetched successfully"
/// error : null
/// statusCode : 200

class RegionLevelResponse {
  RegionLevelResponse({
      RegionLevelData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  RegionLevelResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? RegionLevelData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  RegionLevelData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
RegionLevelResponse copyWith({  RegionLevelData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => RegionLevelResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  RegionLevelData? get data => _data;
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