import 'dart:convert';

PasscodePushData dataFromJson(String str) => PasscodePushData.fromJson(json.decode(str));
String dataToJson(PasscodePushData data) => json.encode(data.toJson());
class PasscodePushData {
  PasscodePushData({
      String? email, 
      num? userId, 
      String? role,}){
    _email = email;
    _userId = userId;
    _role = role;
}

  PasscodePushData.fromJson(dynamic json) {
    _email = json['email'];
    _userId = json['user_id'];
    _role = json['role'];
  }
  String? _email;
  num? _userId;
  String? _role;

  String? get email => _email;
  num? get userId => _userId;
  String? get role => _role;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['user_id'] = _userId;
    map['role'] = _role;
    return map;
  }

}