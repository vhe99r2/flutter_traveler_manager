import 'UserInfo.dart';
import 'dart:convert';

ProfileData dataFromJson(String str) => ProfileData.fromJson(json.decode(str));
String dataToJson(ProfileData data) => json.encode(data.toJson());
class ProfileData {
  ProfileData({
    UserInfo? userInfo,
    List<dynamic>? userConnected,}){
    _userInfo = userInfo;
    _userConnected = userConnected;
  }

  ProfileData.fromJson(dynamic json) {
    _userInfo = json['userInfo'] != null ? UserInfo.fromJson(json['userInfo']) : null;
    if (json['userConnected'] != null) {
      _userConnected = [];
      json['userConnected'].forEach((v) {
        //_userConnected?.add(Dynamic.fromJson(v));
      });
    }
  }
  UserInfo? _userInfo;
  List<dynamic>? _userConnected;

  UserInfo? get userInfo => _userInfo;
  List<dynamic>? get userConnected => _userConnected;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_userInfo != null) {
      map['userInfo'] = _userInfo?.toJson();
    }
    if (_userConnected != null) {
      map['userConnected'] = _userConnected?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}