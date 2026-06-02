import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../repositories/profile_repository.dart';

class InstituteProfileUpdateUsecase
    implements UseCase<SignupResponse, ProfileUpdateParams> {
  final ProfileRepository repository;

  InstituteProfileUpdateUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      ProfileUpdateParams params) async {
    return await repository.updateProfileData(params);
  }
}

class ProfileUpdateParams {
  final String? firstName;
  final String? lastName;
  final String? website;
  final String? companyName;
  final String? industry;
  final int? companySize;
  final int? roleOfAdmin;
  final int? primaryUseOfApp;
  final int? organizationCollectionSize;
  final File? filesProfile;
  final File? filesBanner;

  const ProfileUpdateParams(
      {required this.firstName,
      required this.lastName,
      required this.website,
      required this.companyName,
      required this.industry,
      required this.companySize,
      required this.roleOfAdmin,
      required this.primaryUseOfApp,
      required this.organizationCollectionSize,
      required this.filesProfile,
      required this.filesBanner});

  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "company_website": website,
        "company_name": companyName,
        "industry": industry,
        "roleOfAdmin": roleOfAdmin,
        "company_size": companySize,
        "primary_use_of_app": primaryUseOfApp,
        "organization_collection_size": organizationCollectionSize,
      };

  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFilesProfile = [];
    List<MultipartFile> imageMultipartFilesBanner = [];

    print("primary use of app id---$primaryUseOfApp");
    if (filesProfile != null) {
      String fileName = filesProfile!.path.split('/').last;
      String? mimeType = lookupMimeType(filesProfile!.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      imageMultipartFilesProfile.add(
        await MultipartFile.fromFile(filesProfile!.path,
            filename: fileName, contentType: mediaType),
      );
    }

    if (filesBanner != null) {
      String fileName = filesBanner!.path.split('/').last;
      String? mimeType = lookupMimeType(filesBanner!.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      imageMultipartFilesBanner.add(
        await MultipartFile.fromFile(filesBanner!.path,
            filename: fileName, contentType: mediaType),
      );
    }

    return FormData.fromMap({
      'profile': imageMultipartFilesProfile,
      'banner': imageMultipartFilesBanner,
      "firstName": firstName,
      "lastName": lastName,
      "company_website": website,
      "company_name": companyName,
      "industry": industry,
      "roleOfAdmin": roleOfAdmin,
      "company_size": companySize,
      "primary_use_of_app": primaryUseOfApp,
      "organization_collection_size": organizationCollectionSize,
    });
  }
}
