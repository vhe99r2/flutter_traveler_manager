

import 'SitePhotoDetailData.dart';

/// data : {"id":1647,"image_link":"https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/collection/objects3d/model2024-12-23T08-16-03.glb?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20250304%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20250304T101441Z&X-Amz-Expires=3600&X-Amz-Signature=e61436c887ecf3ffa7147640cd4c280af67875345c00d2e66dc66f785e19d372&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject","is_video":false,"video_id":null,"organization_tmo_site_id":364,"collection_id":45,"image_order":2,"collection_photo_id":364,"image_title":"Media Item 2","description":"sdfdf","audio_file_link":null,"is_title_image":false,"image_latitude":"","image_longitude":"","location":"df","people":"dsfd","objects":"df","themes":"df","is_save_enabled":true,"qr_generation":true,"status":true,"created_at":"2025-03-20T10:17:02.597Z","updated_at":"2025-03-20T10:17:02.597Z","object_image_id":45,"organizationTmoSite":{"id":364,"photo_album_name":"Test 3D video","album_location":true,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"small_group_price":null,"large_group_price":null,"created_by":154,"organization_detail_id":95,"multilingual":true,"thankyou_message":"Thanks","album_description":"Thest","downloadable_message":"Thanks","is_draft":false,"status":true,"status_type":1,"created_at":"2025-03-04T10:16:27.000Z","updated_at":"2025-03-20T10:17:29.956Z","is_free":false,"content_type":"STANDARD","distance_type":"STANDARD"},"OrganizationTmoSitePhotoSource":[{"id":1555,"organization_tmo_site_photo_id":1647,"image_source":2,"generated_id":0,"organization_collection_id":45,"image_repository_id":1,"created_at":"2025-03-20T10:17:02.567Z","updated_at":"2025-03-20T10:17:02.567Z","status":true}]}
/// message : "Photo Details fetched successfully"
/// error : null
/// statusCode : 200

class SitePhotoDetailResponse {
  SitePhotoDetailResponse({
    SitePhotoDetailData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  SitePhotoDetailResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? SitePhotoDetailData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  SitePhotoDetailData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
SitePhotoDetailResponse copyWith({  SitePhotoDetailData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => SitePhotoDetailResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  SitePhotoDetailData? get data => _data;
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