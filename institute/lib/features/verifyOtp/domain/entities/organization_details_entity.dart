import 'dart:core';

import 'package:equatable/equatable.dart';

class OrganizationDetailsEntity extends Equatable {
  final int id;
  final String firstName;
  final String lastName;
  final int userId;
  final String phoneId;
  final String duoId;
  final int contactCountryCode;
  final String contactNumber;
  final int roleOfAdmin;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int organizationDetailId;
  final String? profileImage;

  const OrganizationDetailsEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.userId,
    required this.phoneId,
    required this.duoId,
    required this.contactCountryCode,
    required this.contactNumber,
    required this.roleOfAdmin,
    required this.createdAt,
    required this.updatedAt,
    required this.organizationDetailId,
    this.profileImage,
  });

  @override
  List<Object?> get props => [id, firstName, lastName, userId, duoId];
}
