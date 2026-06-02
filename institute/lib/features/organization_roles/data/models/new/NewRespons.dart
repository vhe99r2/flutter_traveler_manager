
import 'OrganizationRoleData.dart';

/// data : {"items":[{"name":"test 3","description":"jvvj","id":10,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]},{"name":"ravi","description":"gi hi","id":11,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":4,"name":"Non Admin","description":null}}]},{"name":"Test34","description":"hh","id":12,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]},{"name":"coordinator","description":"hdj","id":13,"RoleOfAdminPermissions":[{"organization_member_roles":{"id":1,"name":"Admin","description":"vhg"}}]}],"meta":{"totalItems":4,"totalPages":1,"currentPage":1}}
/// message : "Roles of admin fetched successfully"
/// error : null
/// statusCode : 200

class NewRespons {
  NewRespons({
    OrganizationRoleData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  NewRespons.fromJson(dynamic json) {
    _data = json['data'] != null ? OrganizationRoleData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  OrganizationRoleData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
NewRespons copyWith({  OrganizationRoleData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => NewRespons(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  OrganizationRoleData? get data => _data;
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