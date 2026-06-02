import 'dart:convert';
import 'package:tmo/featuers/verifyOtp/domain/entities/user_data/user_login_detail.dart';



VerifyOtpDataModel verifyOtpModelFromJson(String str) => VerifyOtpDataModel.fromJson(json.decode(str));

String verifyOtpModelToJson(VerifyOtpDataModel data) => json.encode(data.toJson());

class VerifyOtpDataModel extends UserLoginDetail {
  const VerifyOtpDataModel({
    required super.accessToken,
    required super.role,
    required super.refreshToken,
    required super.email,
  });

  factory VerifyOtpDataModel.fromJson(Map<String, dynamic> json) => VerifyOtpDataModel(
    accessToken: json["accessToken"],
    role: json["role"],
    refreshToken: json["refreshToken"],
    email: json["email"],
  );

  Map<String, dynamic> toJson() => {
    "accessToken": accessToken,
    "role": role,
    "refreshToken": refreshToken,
    "email": email,

  };
}



