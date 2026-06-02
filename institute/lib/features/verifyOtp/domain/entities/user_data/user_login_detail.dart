import 'package:equatable/equatable.dart';

class UserLoginDetail extends Equatable {
  final String accessToken;
  final String role;
  final String refreshToken;
  final String email;

  const UserLoginDetail({
    required this.accessToken,
    required this.role,
    required this.refreshToken,
    required this.email,
  });

  @override
  List<Object> get props => [
        accessToken,
        role,
        refreshToken,
        email,
      ];
}
