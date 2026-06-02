import 'Data.dart';

/// data : {"items":[{"id":364,"photo_album_name":"Test 3D video","album_location":true,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"Thanks","album_description":"Thest","downloadable_message":"Thanks","is_draft":false,"status":true,"status_type":1,"created_at":"2025-03-04T10:16:27.000Z","updated_at":"2025-03-20T10:17:29.956Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":2}},{"id":363,"photo_album_name":"Test audio","album_location":true,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"gfg","album_description":"sdfdf","downloadable_message":"dfgg","is_draft":false,"status":true,"status_type":2,"created_at":"2025-02-26T11:36:52.000Z","updated_at":"2025-03-03T05:11:38.000Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":2}},{"id":362,"photo_album_name":"Test draft","album_location":true,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"dfvd","album_description":"dfd","downloadable_message":"dfd","is_draft":false,"status":true,"status_type":3,"created_at":"2025-02-10T11:41:41.000Z","updated_at":"2025-02-26T11:35:23.000Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":0}},{"id":341,"photo_album_name":"site testing","album_location":false,"organization_viewer":1,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"test","album_description":"test","downloadable_message":"test","is_draft":false,"status":true,"status_type":1,"created_at":"2025-01-21T11:06:20.000Z","updated_at":"2025-01-21T11:06:32.727Z","is_free":false,"content_type":"SHORTENED","distance_type":"SHORTENED","_count":{"UserVisitedTmoSites":1}},{"id":340,"photo_album_name":"site testing 99","album_location":true,"organization_viewer":1,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"test","album_description":"test","downloadable_message":"test","is_draft":false,"status":true,"status_type":1,"created_at":"2025-01-21T11:04:15.000Z","updated_at":"2025-01-21T11:04:56.699Z","is_free":false,"content_type":"SHORTENED","distance_type":"SHORTENED","_count":{"UserVisitedTmoSites":1}},{"id":338,"photo_album_name":"site testing","album_location":false,"organization_viewer":1,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"test","album_description":"test","downloadable_message":"test","is_draft":false,"status":true,"status_type":1,"created_at":"2025-01-21T10:51:20.000Z","updated_at":"2025-01-21T11:07:08.157Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":0}},{"id":326,"photo_album_name":"side test indoor","album_location":true,"organization_viewer":1,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"txtc","album_description":"ddd","downloadable_message":"ydt","is_draft":false,"status":true,"status_type":1,"created_at":"2025-01-20T09:28:06.000Z","updated_at":"2025-01-20T09:34:16.504Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":0}},{"id":325,"photo_album_name":"test out door","album_location":false,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"jfj","album_description":"bxhn","downloadable_message":"djjd","is_draft":false,"status":true,"status_type":1,"created_at":"2025-01-20T07:56:13.000Z","updated_at":"2025-01-21T10:06:31.229Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":1}},{"id":311,"photo_album_name":"Ravi test1 ","album_location":true,"organization_viewer":3,"organization_subcollection_id":null,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"Thanks test","album_description":"asfsdf","downloadable_message":"saddfd","is_draft":false,"status":true,"status_type":1,"created_at":"2025-01-10T10:03:58.000Z","updated_at":"2025-01-10T10:04:00.724Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD","_count":{"UserVisitedTmoSites":0}},{"id":291,"photo_album_name":"test 2","album_location":true,"organization_viewer":2,"organization_subcollection_id":null,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"gg","album_description":"ch","downloadable_message":"c","is_draft":false,"status":true,"status_type":1,"created_at":"2024-12-30T11:45:56.000Z","updated_at":"2024-12-30T11:45:56.000Z","is_free":false,"content_type":"SHORTENED","distance_type":"SHORTENED","_count":{"UserVisitedTmoSites":0}}],"meta":{"totalItems":20,"totalPages":2,"currentPage":1}}
/// message : "Site Visitors Collected Successfully"
/// error : null
/// statusCode : 200

class SiteVisitorResponse {
  SiteVisitorResponse({
      Data? data, 
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SiteVisitorResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  Data? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
SiteVisitorResponse copyWith({  Data? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => SiteVisitorResponse(  data: data ?? _data,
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