

import 'package:tmo/featuers/resetPassword/domain/entities/reset_password_response.dart';

class ResetPasswordResponseModel  extends ResetPasswordResponse{
  ResetPasswordResponseModel({required super.status, required super.message, required super.statusCode, required super.error});

  factory ResetPasswordResponseModel.fromJson(Map<String,dynamic> map) => ResetPasswordResponseModel(
    message: map['message'],
    statusCode: map['statusCode'],
    status: map['status'],
    error: map['error'],
  );

  factory ResetPasswordResponseModel.fromEntity(ResetPasswordResponse entity) => ResetPasswordResponseModel(
    message: entity.message,
    statusCode: entity.statusCode,
    status: entity.status,
    error: entity.error,
  );


}