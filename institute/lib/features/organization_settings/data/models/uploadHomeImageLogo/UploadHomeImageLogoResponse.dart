
import 'HomeImageLogoData.dart';

/// data : {"id":95,"company_name":"talentelgia ","industry":"Technology","entity_type":null,"company_size":2,"primaryUseOfAppId":1,"organization_collection_size":1,"created_at":"2024-11-14T11:12:09.132Z","updated_at":"2025-02-20T05:54:40.247Z","user_id":154,"company_website":"www.talentlgia.com","plan_id":null,"organizationProductPlansId":1,"profile_image":null,"bannerImage":null,"home_screen_image":"image-d5b8.png","logo_image":null,"collection_size":"3058669","sites_size":"0","otherData_size":"0","tmoPlansId":null}
/// message : "Home screen and logo added successfully"
/// error : null
/// statusCode : 200

class UploadHomeImageLogoResponse {
  UploadHomeImageLogoResponse({
    HomeImageLogoData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  UploadHomeImageLogoResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? HomeImageLogoData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  HomeImageLogoData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
UploadHomeImageLogoResponse copyWith({  HomeImageLogoData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => UploadHomeImageLogoResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  HomeImageLogoData? get data => _data;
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