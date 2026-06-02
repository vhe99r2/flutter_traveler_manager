import 'data_usage_detail.dart';

/// data : {"collection_size":0,"sites_size":0,"otherData_size":0,"unit":"MB"}
/// message : "Data Usage fetched successfully"
/// error : ""
/// statusCode : 200

class DataUsageDetailResponse {
  DataUsageDetailResponse({
    DataUsageDetail? data,
      String? message, 
      String? error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  DataUsageDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? DataUsageDetail.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  DataUsageDetail? _data;
  String? _message;
  String? _error;
  num? _statusCode;
DataUsageDetailResponse copyWith({  DataUsageDetail? data,
  String? message,
  String? error,
  num? statusCode,
}) => DataUsageDetailResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  DataUsageDetail? get data => _data;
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