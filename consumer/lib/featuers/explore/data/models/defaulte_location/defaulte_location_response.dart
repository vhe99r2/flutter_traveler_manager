
import 'defaulte_location_data.dart';

/// data : {"id":1,"location_name":"Central Park","city":"New York","state":"NY","country":"USA","latitude":40.785091,"longitude":-73.968285,"created_by":185,"status":true,"created_at":"2026-02-06T16:41:10.000Z","updated_at":"2026-02-06T16:41:10.000Z","deleted_at":null,"isDefault":true}
/// message : "Location fetched successfully"
/// error : null
/// statusCode : 200

class DefaultLocationResponse {
  DefaultLocationResponse({
    DefaultLocationData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  DefaultLocationResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? DefaultLocationData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  DefaultLocationData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  DefaultLocationResponse copyWith({  DefaultLocationData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => DefaultLocationResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  DefaultLocationData? get data => _data;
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