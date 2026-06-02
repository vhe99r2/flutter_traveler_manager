import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String userId;
  final String name;
  final String token;

  final String email;

  const User({
    required this.userId,
    required this.name,
    required this.token,
    required this.email,
  });

  @override
  List<Object> get props => [
        userId,
        name,
        token,
        email,
      ];

  Object? toJson() {
    return null;
  }
}
