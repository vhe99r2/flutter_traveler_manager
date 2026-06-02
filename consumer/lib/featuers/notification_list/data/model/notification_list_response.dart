import 'notification_list_data.dart';

/// data : [{"created_at":"2026-02-20T07:38:34.591Z","description":"","siteId":396,"siteName":"ravi test mohali","siteImage":"/collection/images/424/1745211075399-temp_compressed_17452109738104474.jpg","sharedBy":{"name":"tlgt","image":"/1745844414290_06fa41f88e3bf27ec0e6dfc5e2117e0852ec9ccd74c3c140cc64ec4fbefe85d8.jpg"}}]
/// message : "Notifications list fetched successfully"
/// error : null
/// statusCode : 200

class NotificationListResponse {
  NotificationListResponse({
    List<NotificationListData>? data,
    String? message,
    dynamic error,
    num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
  }

  NotificationListResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(NotificationListData.fromJson(v));
      });
    }
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<NotificationListData>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
  NotificationListResponse copyWith({  List<NotificationListData>? data,
    String? message,
    dynamic error,
    num? statusCode,
  }) => NotificationListResponse(  data: data ?? _data,
    message: message ?? _message,
    error: error ?? _error,
    statusCode: statusCode ?? _statusCode,
  );
  List<NotificationListData>? get data => _data;
  String? get message => _message;
  dynamic get error => _error;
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