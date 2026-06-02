import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo/featuers/signup/domain/repositories/signup_repository.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../../signup/data/models/user/signup_response.dart';
import '../repositories/profile_repository.dart';

class ConsumerProfileUpdateUsecase implements UseCase<SignupResponse, ProfileUpdateParams> {
  final ProfileRepository repository;

  ConsumerProfileUpdateUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(ProfileUpdateParams params) async {
    return await repository.updateProfileData(params);
  }
}

class ProfileUpdateParams  {
  final String? firstName;
  final String? lastName;
  final String? userName;
  final String? countryName;
  final int? language;
  final File? filesProfile;
  final File? filesBanner;

  const ProfileUpdateParams(
      {required this.firstName,
      required this.lastName,
      required this.userName,
      required this.countryName,
      required this.language,
      required this.filesProfile,
      required this.filesBanner
      });

  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "username": userName,
        "country_name": countryName,
        "language": language
      };

  Future<FormData> toFormData() async {
    print("language---> ${language}");
    List<MultipartFile> imageMultipartFilesProfile = [];
    List<MultipartFile> imageMultipartFilesBanner = [];
    if (filesProfile!=null) {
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

    if (filesBanner!=null) {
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
    print("language---> ${language}");
    return FormData.fromMap({
      'profile': imageMultipartFilesProfile,
      'banner': imageMultipartFilesBanner,
      "firstName": firstName,
      "lastName": lastName,
      "country_name": countryName,
      "language": language,
    });
  }

}
