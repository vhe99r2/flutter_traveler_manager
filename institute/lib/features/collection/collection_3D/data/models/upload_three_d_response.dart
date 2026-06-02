import 'package:tmo_institution/features/collection/collection_3D/data/models/upload_three_d_data.dart';


/// data : {"filePath":"collection/objects3d/1767947055817_16a690b793438f4bafc2743e6b87318bcf821cd27712bd200cf3ff0befcf09c1.obj","url":"https://testing-proj12.s3.us-east-1.amazonaws.com/tmo/uploads/collection/objects3d/1767947055817_16a690b793438f4bafc2743e6b87318bcf821cd27712bd200cf3ff0befcf09c1.obj?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Content-Sha256=UNSIGNED-PAYLOAD&X-Amz-Credential=AKIA3FLDYMWCU23FIRNF%2F20260109%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20260109T082421Z&X-Amz-Expires=3600&X-Amz-Signature=e655c4c6d310688d9307cb17e23016a24fa7b57dfa35212171d7f44be87b30e2&X-Amz-SignedHeaders=host&x-amz-checksum-mode=ENABLED&x-id=GetObject"}
/// message : "3d file uploaded successfully"
/// error : null
/// statusCode : 200

class UploadThreeDResponse {
  UploadThreeDResponse({
    UploadThreeDData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  UploadThreeDResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? UploadThreeDData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  UploadThreeDData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;
UploadThreeDResponse copyWith({  UploadThreeDData? data,
  String? message,
  dynamic error,
  num? statusCode,
}) => UploadThreeDResponse(  data: data ?? _data,
  message: message ?? _message,
  error: error ?? _error,
  statusCode: statusCode ?? _statusCode,
);
  UploadThreeDData? get data => _data;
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