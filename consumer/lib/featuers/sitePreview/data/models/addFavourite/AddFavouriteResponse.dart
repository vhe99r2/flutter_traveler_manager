import 'AddFavouriteData.dart';
import 'dart:convert';

AddFavouriteResponse addFavouriteResponseFromJson(String str) => AddFavouriteResponse.fromJson(json.decode(str));
String addFavouriteResponseToJson(AddFavouriteResponse data) => json.encode(data.toJson());
class AddFavouriteResponse {
  AddFavouriteResponse({
    AddFavouriteData? data,
      String? message, 
      dynamic error, 
      num? statusCode,}){
    _data = data;
    _message = message;
    _error = error;
    _statusCode = statusCode;
}

  AddFavouriteResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? AddFavouriteData.fromJson(json['data']) : null;
    _message = json['message'];
    _error = json['error'];
    _statusCode = json['statusCode'];
  }
  AddFavouriteData? _data;
  String? _message;
  dynamic _error;
  num? _statusCode;

  AddFavouriteData? get data => _data;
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