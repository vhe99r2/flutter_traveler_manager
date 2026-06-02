import 'invite_tmo_site_qr_data.dart';

/// data : {"id":38,"adults":2,"childrens":3,"type":"Standard","amount":7,"currency":"usd","payment_status":"success","organization_tmo_site_id":364,"user_id":152,"created_at":"2025-03-17T09:49:20.015Z","qr_code":"https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/organizations/364/tickets/38_1742204960099_c6bf7343be6971de3f06e67a32ab5548dc920dc050df9311e40e37cc8bd72d10.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20250317%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20250317T095253Z&X-Amz-Expires=3600&X-Amz-Signature=980144ac61433f5de561a0f5e29b6b4eb0decabe3e3765f070e2d4dfaf228ae7&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject","invites_adults":[],"invites_children":[]}
/// message : "Successfully get ticket detail"
/// error : null
/// statusCode : 200

class InviteTmoSiteQrResponse {
  InviteTmoSiteQrResponse({
    InviteTmoSiteQrData? data,
      String? message,
      String? error,
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  InviteTmoSiteQrResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? InviteTmoSiteQrData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  InviteTmoSiteQrData? _data;
  String? _message;
  String? _error;
  num? _statusCode;
  InviteTmoSiteQrResponse copyWith({  InviteTmoSiteQrData? data,
  String? message,
  String? error,
  num? statusCode,
}) => InviteTmoSiteQrResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  InviteTmoSiteQrData? get data => _data;
  String? get message => _message;
  String? get error => _error;
  num? get statusCode => _statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data;
    }
    map['message'] = _message;
    map['error'] = _error;
    map['statusCode'] = _statusCode;
    return map;
  }

}


