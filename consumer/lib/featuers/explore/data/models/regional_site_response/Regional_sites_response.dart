import '../tmo_site_near_by_items.dart';
import 'Data.dart';

/// data : [{"tmo_site_id":1,"photo_album_name":"my first site","album_location":2,"organization_viewer":3,"organization_subcollection_id":1,"individual_user_price":null,"created_by":3,"created_by_user":"ravi50@yopmail.com","created_by_org":"tlgt","organization_detail_id":1,"album_longitude":"76.804198","album_latitude":"30.651214","indoor_longitude":"76.804198","indoor_latitude":"30.651214","outdoor_longitude":null,"qr_generation":0,"outdoor_latitude":null,"image_id":1,"image_link":"https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/collection/images/1/1756900262590-1000141816.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20250909%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20250909T095815Z&X-Amz-Expires=3600&X-Amz-Signature=2d6f80186d43f1d5a17afaaea170e53463a8c563104118da0c9981c44afe4cf4&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject","is_title_image":1,"image_latitude":"","image_longitude":"","distance":"7.61 km","created_by_organization_name":"tlgt","is_immersive_content":0,"region_level_id":1,"payment_status":1,"payment_id":1,"is_free":0}]
/// message : "Successfully retrieved all organization sites!"
/// error : null
/// statusCode : 200

class RegionalSitesResponse {
  RegionalSitesResponse({
    List<TmoSiteNearByItems>? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  RegionalSitesResponse.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(TmoSiteNearByItems.fromJson(v));
      });
    }
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  List<TmoSiteNearByItems>? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
RegionalSitesResponse copyWith({  List<TmoSiteNearByItems>? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => RegionalSitesResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  List<TmoSiteNearByItems>? get data => _data;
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