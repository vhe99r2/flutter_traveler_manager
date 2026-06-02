import 'package:equatable/equatable.dart';

class ResetPasswordResponse extends Equatable {
  final String? status;
  final String? message;
  final num? statusCode;
  final String? error;
  const ResetPasswordResponse(
      {required this.status,
      required this.message,
      required this.statusCode,
      required this.error});

  @override
  List<Object?> get props => [status, message, statusCode, error];
}
