import 'OrganizationDetails.dart';
import 'dart:convert';

VerifyOtpData dataFromJson(String str) => VerifyOtpData.fromJson(json.decode(str));
String dataToJson(VerifyOtpData data) => json.encode(data.toJson());
class VerifyOtpData {
  Data({
    String? email,
    dynamic username,
    String? accessToken,
    String? refreshToken,
    String? role,
    OrganizationDetails? organizationDetails,}){
    _email = email;
    _username = username;
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _role = role;
    _organizationDetails = organizationDetails;
  }

  VerifyOtpData.fromJson(dynamic json) {
    _email = json['email'];
    _username = json['username'];
    _accessToken = json['accessToken'];
    _refreshToken = json['refreshToken'];
    _role = json['role'];
    _organizationDetails = json['organizationDetails'] != null ? OrganizationDetails.fromJson(json['organizationDetails']) : null;
  }
  String? _email;
  dynamic _username;
  String? _accessToken;
  String? _refreshToken;
  String? _role;
  OrganizationDetails? _organizationDetails;

  String? get email => _email;
  dynamic get username => _username;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  String? get role => _role;
  OrganizationDetails? get organizationDetails => _organizationDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['username'] = _username;
    map['accessToken'] = _accessToken;
    map['refreshToken'] = _refreshToken;
    map['role'] = _role;
    if (_organizationDetails != null) {
      map['organizationDetails'] = _organizationDetails?.toJson();
    }
    return map;
  }

}