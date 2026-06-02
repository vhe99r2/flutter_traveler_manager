import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/features/organization_settings/data/models/uploadHomeImageLogo/UploadHomeImageLogoResponse.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../repositories/organization_setting_repository.dart';



class InstituteHomeBannerLogoUploadUsecase
    implements UseCase<UploadHomeImageLogoResponse, HomeBannerImageLogoParams> {

final OrganizationSettingRepository repository;
  InstituteHomeBannerLogoUploadUsecase(this.repository);

  @override
  Future<Either<Failure, UploadHomeImageLogoResponse>> call(
      HomeBannerImageLogoParams params) async {
    return await repository.uploadHomeLogoImage(params);
  }
}

class HomeBannerImageLogoParams {

  final File? filesLogo;
  final File? filesHomeBanner;

  const HomeBannerImageLogoParams(
      {
      required this.filesLogo,
      required this.filesHomeBanner});

  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFilesLogo = [];
    List<MultipartFile> imageMultipartFilesHomeBanner = [];

    if (filesLogo != null) {
      String fileName = filesLogo!.path.split('/').last;
      String? mimeType = lookupMimeType(filesLogo!.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      imageMultipartFilesLogo.add(
        await MultipartFile.fromFile(filesLogo!.path,
            filename: fileName, contentType: mediaType),
      );
    }

    if (filesHomeBanner != null) {
      String fileName = filesHomeBanner!.path.split('/').last;
      String? mimeType = lookupMimeType(filesHomeBanner!.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      imageMultipartFilesHomeBanner.add(
        await MultipartFile.fromFile(filesHomeBanner!.path,
            filename: fileName, contentType: mediaType),
      );
    }
    return FormData.fromMap({
      'logo': imageMultipartFilesLogo,
      'home_screen': imageMultipartFilesHomeBanner,
    });
  }
}
