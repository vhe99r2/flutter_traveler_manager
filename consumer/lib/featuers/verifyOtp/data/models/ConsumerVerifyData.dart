import 'ConsumerDetails.dart';
import 'dart:convert';

ConsumerVerifyData dataFromJson(String str) => ConsumerVerifyData.fromJson(json.decode(str));
String dataToJson(ConsumerVerifyData data) => json.encode(data.toJson());
class ConsumerVerifyData {
  ConsumerVerifyData({
    String? email,
    String? accessToken,
    String? refreshToken,
    String? role,
    ConsumerDetails? consumerDetails,}){
    _email = email;
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _role = role;
    _consumerDetails = consumerDetails;
  }

  ConsumerVerifyData.fromJson(dynamic json) {
    _email = json['email'];
    _accessToken = json['accessToken'];
    _refreshToken = json['refreshToken'];
    _role = json['role'];
    _consumerDetails = json['consumerDetails'] != null ? ConsumerDetails.fromJson(json['consumerDetails']) : null;
  }
  String? _email;
  String? _accessToken;
  String? _refreshToken;
  String? _role;
  ConsumerDetails? _consumerDetails;

  String? get email => _email;
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  String? get role => _role;
  ConsumerDetails? get consumerDetails => _consumerDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['accessToken'] = _accessToken;
    map['refreshToken'] = _refreshToken;
    map['role'] = _role;
    if (_consumerDetails != null) {
      map['consumerDetails'] = _consumerDetails?.toJson();
    }
    return map;
  }

}