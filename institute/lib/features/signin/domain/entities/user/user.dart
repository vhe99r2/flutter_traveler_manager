import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String email;
  final String accessToken;
  final String refreshToken;
  final String role;


  const User({
    required this.email,
    required this.accessToken,
    required this.refreshToken,
    required this.role,
  });

  @override
  List<Object> get props => [
    email,
    accessToken,
    refreshToken,
    role,
  ];
}