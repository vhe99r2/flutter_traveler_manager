
import 'organization_type_data.dart';
import 'organization_type_data_items.dart';

/// data : {"items":[{"id":1,"name":"Museum","status":true,"isRegional":false,"createdAt":"2025-04-09T08:18:52.639Z","updatedAt":"2025-04-09T08:18:52.639Z"},{"id":2,"name":"Collector","status":true,"isRegional":false,"createdAt":"2025-04-09T08:18:52.639Z","updatedAt":"2025-04-09T08:18:52.639Z"},{"id":3,"name":"City Hall","status":true,"isRegional":true,"createdAt":"2025-04-09T08:18:52.639Z","updatedAt":"2025-04-09T08:18:52.639Z"},{"id":4,"name":"Town","status":true,"isRegional":true,"createdAt":"2025-04-09T08:18:52.639Z","updatedAt":"2025-04-09T08:18:52.639Z"}],"meta":{"totalItems":4,"totalPages":1,"currentPage":1}}
/// message : "Organization Types fetched successfully"
/// error : null
/// statusCode : 200

class OrganizationTypesResponse {
  OrganizationTypesResponse({
    OrganizationTypeData? data,
      String? message, 
      String? error,
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  OrganizationTypesResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? OrganizationTypeData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationTypeData? _data;
  String? _message;
  String? _error;
  num? _statusCode;
OrganizationTypesResponse copyWith({  OrganizationTypeData? data,
  String? message,
  String? error,
  num? statusCode,
}) => OrganizationTypesResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  OrganizationTypeData? get data => _data;
  String? get message => _message;
  String? get error => _error;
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