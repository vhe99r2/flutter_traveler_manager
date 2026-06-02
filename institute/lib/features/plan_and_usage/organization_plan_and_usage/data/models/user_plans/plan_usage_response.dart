import 'plan_usage_response_data.dart';

/// data : {"organizationId":95,"plan":{"id":1,"size":1024,"plan_details":"1024 GB data storage \n data import \n Organization Dashboard \n 1 User License","monthly_features":"Collection Management \n 10 images to 3D scans \n Visitor Site Creation \n 1 Indoor site with variations \n 1 Outdoor site with variations \n 20 Generated Images \n 10 Generated Videos (10 Seconds each)","price":null,"currency":null,"created_at":"2025-01-24T06:11:39.134Z","updated_at":"2025-01-24T06:11:39.134Z","status":true},"numberOfUsers":2,"totalDataUsed":null,"unit":"GB"}
/// message : "User Plans fetched successfully"
/// error : null
/// statusCode : 200

class PlanUsageResponse {
  PlanUsageResponse({
      Data? data, 
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  PlanUsageResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  Data? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
PlanUsageResponse copyWith({  Data? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => PlanUsageResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  Data? get data => _data;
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