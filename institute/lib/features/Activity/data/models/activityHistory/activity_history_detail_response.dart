import 'activity_history_detail_data.dart';

/// data : {"name":"Indiv","image_link":"http://localhost:3000/uploads/collection/images/424/1746000475411-image_picker_C3702F6B-0758-4D91-A0B7-8ECC3F266D8C-32140-00002E80D823A65A.png","user_data":"ravi yadav","collection_id":424,"child_collection_id":null,"finalData":[{"updatedFields":"Created Item","updated_at":"2025-04-30T08:06:43.302Z"},{"updatedFields":"Updated Owner","updated_at":"2025-04-30T08:07:55.403Z"},{"updatedFields":"Updated Move To","updated_at":"2025-04-30T08:08:29.411Z"},{"updatedFields":"Updated Source Organization","updated_at":"2025-04-30T10:25:41.052Z"}]}
/// message : "Organization collection fetched successfully"
/// error : null
/// statusCode : 200

class ActivityHistoryDetailResponse {
  ActivityHistoryDetailResponse({
    ActivityHistoryDetailData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  ActivityHistoryDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? ActivityHistoryDetailData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  ActivityHistoryDetailData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
ActivityHistoryDetailResponse copyWith({  ActivityHistoryDetailData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => ActivityHistoryDetailResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  ActivityHistoryDetailData? get data => _data;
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