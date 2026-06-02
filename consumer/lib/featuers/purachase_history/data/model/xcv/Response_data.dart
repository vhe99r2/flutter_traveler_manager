import 'Data.dart';

/// data : {"items":[{"id":109,"payment_intent_id":"pi_3RMQqwAiDbqGWPWk0pzqjfop","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organizationTmoSite":{"id":396,"photo_album_name":"ravi test mohali"},"created_at":"2025-05-08T09:34:55.048Z"},{"id":108,"payment_intent_id":"pi_3RMPJzAiDbqGWPWk1iHGxO3h","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organizationTmoSite":{"id":382,"photo_album_name":"Chandigarh region v1"},"created_at":"2025-05-08T07:56:48.069Z"},{"id":107,"payment_intent_id":"pi_3RMObIAiDbqGWPWk1mr5i1Qc","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organizationTmoSite":{"id":394,"photo_album_name":"new site "},"created_at":"2025-05-08T07:10:36.231Z"},{"id":106,"payment_intent_id":"pi_3RMOaAAiDbqGWPWk1jAF9ZZB","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organizationTmoSite":{"id":394,"photo_album_name":"new site "},"created_at":"2025-05-08T07:09:26.887Z"},{"id":105,"payment_intent_id":"pi_3RM4NRAiDbqGWPWk0H3D5Mqm","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organizationTmoSite":{"id":393,"photo_album_name":"hello outside gym "},"created_at":"2025-05-07T09:34:58.173Z"},{"id":104,"payment_intent_id":"pi_3RM3BmAiDbqGWPWk0N5uFz33","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organizationTmoSite":{"id":392,"photo_album_name":"outside gym"},"created_at":"2025-05-07T08:18:50.956Z"},{"id":103,"payment_intent_id":"pi_3RM39xAiDbqGWPWk03pBJFYc","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organizationTmoSite":{"id":392,"photo_album_name":"outside gym"},"created_at":"2025-05-07T08:16:58.041Z"},{"id":102,"payment_intent_id":"pi_3RM2mrAiDbqGWPWk0nJa3EKW","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organizationTmoSite":{"id":391,"photo_album_name":"Test out door3"},"created_at":"2025-05-07T07:53:05.450Z"},{"id":101,"payment_intent_id":"pi_3RM2eoAiDbqGWPWk1ql032Ci","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organizationTmoSite":{"id":391,"photo_album_name":"Test out door3"},"created_at":"2025-05-07T07:44:46.339Z"},{"id":100,"payment_intent_id":"pi_3RM13kAiDbqGWPWk13YKNd0Q","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organizationTmoSite":{"id":390,"photo_album_name":"hello outdoor"},"created_at":"2025-05-07T06:02:24.501Z"}],"meta":{"totalItems":10,"totalPages":1,"currentPage":1}}
/// message : "Purhcase history fetched successfully"
/// error : null
/// statusCode : 200

class ResponseData {
  ResponseData({
      Data? data, 
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  ResponseData.fromJson(dynamic json) {
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  Data? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
ResponseData copyWith({  Data? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => ResponseData(  data: data ?? _data,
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