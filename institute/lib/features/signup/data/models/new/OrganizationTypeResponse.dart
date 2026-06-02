import 'Data.dart';

/// data : {"items":[{"id":1,"name":"Cultural Center","is_regional":true,"status":true},{"id":2,"name":"Collector","is_regional":false,"status":true},{"id":3,"name":"City Hall","is_regional":true,"status":true},{"id":4,"name":"City/Town","is_regional":true,"status":true},{"id":5,"name":"Archaeological Site","is_regional":true,"status":true},{"id":6,"name":"Archive","is_regional":false,"status":true},{"id":7,"name":"Art Gallery","is_regional":false,"status":true},{"id":8,"name":"Art School","is_regional":false,"status":true},{"id":9,"name":"Cafe","is_regional":false,"status":true},{"id":10,"name":"Colony/Borough","is_regional":true,"status":true},{"id":11,"name":"Community Theater","is_regional":false,"status":true},{"id":12,"name":"Concert Venue","is_regional":false,"status":true},{"id":13,"name":"Design Institute","is_regional":false,"status":true},{"id":14,"name":"Film Studio","is_regional":false,"status":true},{"id":15,"name":"Historical Site","is_regional":true,"status":true},{"id":16,"name":"Historical Society","is_regional":true,"status":true},{"id":17,"name":"Library","is_regional":false,"status":true},{"id":18,"name":"Museum","is_regional":false,"status":true},{"id":19,"name":"Neighborhood/Suburb","is_regional":true,"status":true},{"id":20,"name":"Newspaper","is_regional":false,"status":true},{"id":21,"name":"Planetarium","is_regional":false,"status":true},{"id":22,"name":"Restaurant","is_regional":false,"status":true},{"id":23,"name":"School","is_regional":false,"status":true},{"id":24,"name":"Sports Venue","is_regional":false,"status":true},{"id":25,"name":"State/Province/Region","is_regional":true,"status":true},{"id":26,"name":"Store","is_regional":false,"status":true},{"id":27,"name":"Theater","is_regional":false,"status":true},{"id":28,"name":"University","is_regional":false,"status":true},{"id":29,"name":"Ward/District/Area","is_regional":true,"status":true},{"id":30,"name":"Zoo","is_regional":false,"status":true}],"meta":{"totalItems":30,"totalPages":1,"currentPage":"1"}}
/// message : "Region levels fetched successfully"
/// error : null
/// statusCode : 200

class OrganizationTypeResponse {
  OrganizationTypeResponse({
      Data? data, 
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  OrganizationTypeResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  Data? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
OrganizationTypeResponse copyWith({  Data? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => OrganizationTypeResponse(  data: data ?? _data,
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