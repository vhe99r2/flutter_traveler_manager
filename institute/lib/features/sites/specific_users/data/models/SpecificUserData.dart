import 'dart:convert';

SpecificUserData dataFromJson(String str) => SpecificUserData.fromJson(json.decode(str));
String dataToJson(SpecificUserData data) => json.encode(data.toJson());
class SpecificUserData {
  SpecificUserData({
      String? email, 
      num? userRoleId, 
      String? username, 
      num? userId, 
      String? firstName, 
      String? lastName, 
      String? profileImage, bool isSelected =false}
      ){
    _email = email;
    _userRoleId = userRoleId;
    _username = username;
    _userId = userId;
    _firstName = firstName;
    _lastName = lastName;
    _isSelected=isSelected;
    _profileImage = profileImage;
}

  SpecificUserData.fromJson(dynamic json) {
    _email = json['email'];
    _userRoleId = json['user_role_id'];
    _username = json['username'];
    _userId = json['user_id'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _profileImage = json['profileImage'];
    _isSelected=false;
  }
  String? _email;
  num? _userRoleId;
  String? _username;
  num? _userId;
  String? _firstName;
  String? _lastName;
  bool _isSelected=false;
  String? _profileImage;

  String? get email => _email;
  num? get userRoleId => _userRoleId;
  String? get username => _username;
  num? get userId => _userId;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  bool get isSelected=>_isSelected;
  String? get profileImage => _profileImage;

  set isSelected(bool value) {
    _isSelected = value;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    map['user_role_id'] = _userRoleId;
    map['username'] = _username;
    map['user_id'] = _userId;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['profileImage'] = _profileImage;
    map['is_selected'] = _isSelected;
    return map;
  }

}