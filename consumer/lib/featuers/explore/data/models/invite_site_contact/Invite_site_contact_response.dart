
import 'Invite_site_contact_data.dart';

/// data : [{"invitee_contact":"ravi28@yopmail.com","user_type":"adult"},{"invitee_contact":"ravi28@yopmail.com","user_type":"adult"}]
/// message : "Successfully retrieved paid tickets"
/// error : ""
/// statusCode : 200

class InviteSiteContactResponse {
  InviteSiteContactResponse({
      List<InviteSiteContactData>? data,
      String? message, 
      String? error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  InviteSiteContactResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(InviteSiteContactData.fromJson(v));
      });
    }
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<InviteSiteContactData>? _data;
  String? _message;
  String? _error;
  num? _statusCode;
InviteSiteContactResponse copyWith({  List<InviteSiteContactData>? data,
  String? message,
  String? error,
  num? statusCode,
}) => InviteSiteContactResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  List<InviteSiteContactData>? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}