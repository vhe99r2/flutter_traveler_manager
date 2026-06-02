import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class CreateOrganizationUserUsecase
    implements
        UseCase<CreateOrganizationUserResponse, CreateOrganizationUserParams> {
  final OrganizationUserRepository repository;
  CreateOrganizationUserUsecase(this.repository);

  @override
  Future<Either<Failure, CreateOrganizationUserResponse>> call(
      CreateOrganizationUserParams params) async {
    return await repository.createOrganizationUser(params);
  }
}

class CreateOrganizationUserParams extends Equatable {
  final String firstName;
  final String lastName;
  final String email;
  final int roleOfAdmin;
  final String contactNumber;
  final String contactCountryCode;
  final int organizationMemberRoleId;
  final String startDate;
  final String endDate;
  final List<File> files;

  const CreateOrganizationUserParams({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.roleOfAdmin,
    required this.contactNumber,
    required this.contactCountryCode,
    required this.organizationMemberRoleId,
    required this.startDate,
    required this.endDate,
    required this.files,
  });

  Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "role_of_admin": roleOfAdmin,
        "contact_number": contactNumber,
        "contact_country_code": contactCountryCode,
        "organization_member_role_id": organizationMemberRoleId,
        "start_date": startDate,
        "end_date": endDate,
      };

  Future<FormData> toFormData() async {
    List<MultipartFile> multipartFiles = [];
    for (File file in files) {
      String fileName = file.path.split('/').last;
      String? mimeType = lookupMimeType(file.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      multipartFiles.add(
        await MultipartFile.fromFile(file.path,
            filename: fileName, contentType: mediaType),
      );
    }

    return FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'role_of_admin': roleOfAdmin.toString(),
      'contact_number': contactNumber,
      'contact_country_code': int.tryParse(contactCountryCode),
      'organization_member_role_id': organizationMemberRoleId.toString(),
      'start_date': startDate,
      'end_date': endDate,
      'files': multipartFiles, // List of files for multi-image upload
    });
  }

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        email,
        roleOfAdmin,
        contactNumber,
        contactCountryCode,
        organizationMemberRoleId,
        startDate,
        endDate,
        files
      ];
}
