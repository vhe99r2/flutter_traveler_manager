import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));
String userToJson(User data) => json.encode(data.toJson());
class User {
  User({
      num? id, 
      String? email, 
      String? password, 
      num? userRoleId, 
      dynamic rememberToken, 
      dynamic otp, 
      dynamic otpExpiresAt, 
      bool? isEmailVerified, 
      bool? isApproved, 
      bool? status, 
      dynamic rejectReason, 
      String? createdAt, 
      String? updatedAt, 
      dynamic approvedBy, 
      dynamic approvedAt, 
      dynamic emailVerifiedAt, 
      dynamic activationExpiresAt, 
      dynamic activationToken, 
      String? username,}){
    _id = id;
    _email = email;
    _password = password;
    _userRoleId = userRoleId;
    _rememberToken = rememberToken;
    _otp = otp;
    _otpExpiresAt = otpExpiresAt;
    _isEmailVerified = isEmailVerified;
    _isApproved = isApproved;
    _status = status;
    _rejectReason = rejectReason;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _approvedBy = approvedBy;
    _approvedAt = approvedAt;
    _emailVerifiedAt = emailVerifiedAt;
    _activationExpiresAt = activationExpiresAt;
    _activationToken = activationToken;
    _username = username;
}

  User.fromJson(dynamic json) {
    _id = json['id'];
    _email = json['email'];
    _password = json['password'];
    _userRoleId = json['user_role_id'];
    _rememberToken = json['remember_token'];
    _otp = json['otp'];
    _otpExpiresAt = json['otp_expires_at'];
    _isEmailVerified = json['is_email_verified'];
    _isApproved = json['is_approved'];
    _status = json['status'];
    _rejectReason = json['reject_reason'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _approvedBy = json['approved_by'];
    _approvedAt = json['approved_at'];
    _emailVerifiedAt = json['email_verified_at'];
    _activationExpiresAt = json['activation_expires_at'];
    _activationToken = json['activation_token'];
    _username = json['username'];
  }
  num? _id;
  String? _email;
  String? _password;
  num? _userRoleId;
  dynamic _rememberToken;
  dynamic _otp;
  dynamic _otpExpiresAt;
  bool? _isEmailVerified;
  bool? _isApproved;
  bool? _status;
  dynamic _rejectReason;
  String? _createdAt;
  String? _updatedAt;
  dynamic _approvedBy;
  dynamic _approvedAt;
  dynamic _emailVerifiedAt;
  dynamic _activationExpiresAt;
  dynamic _activationToken;
  String? _username;

  num? get id => _id;
  String? get email => _email;
  String? get password => _password;
  num? get userRoleId => _userRoleId;
  dynamic get rememberToken => _rememberToken;
  dynamic get otp => _otp;
  dynamic get otpExpiresAt => _otpExpiresAt;
  bool? get isEmailVerified => _isEmailVerified;
  bool? get isApproved => _isApproved;
  bool? get status => _status;
  dynamic get rejectReason => _rejectReason;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  dynamic get approvedBy => _approvedBy;
  dynamic get approvedAt => _approvedAt;
  dynamic get emailVerifiedAt => _emailVerifiedAt;
  dynamic get activationExpiresAt => _activationExpiresAt;
  dynamic get activationToken => _activationToken;
  String? get username => _username;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['email'] = _email;
    map['password'] = _password;
    map['user_role_id'] = _userRoleId;
    map['remember_token'] = _rememberToken;
    map['otp'] = _otp;
    map['otp_expires_at'] = _otpExpiresAt;
    map['is_email_verified'] = _isEmailVerified;
    map['is_approved'] = _isApproved;
    map['status'] = _status;
    map['reject_reason'] = _rejectReason;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['approved_by'] = _approvedBy;
    map['approved_at'] = _approvedAt;
    map['email_verified_at'] = _emailVerifiedAt;
    map['activation_expires_at'] = _activationExpiresAt;
    map['activation_token'] = _activationToken;
    map['username'] = _username;
    return map;
  }

}