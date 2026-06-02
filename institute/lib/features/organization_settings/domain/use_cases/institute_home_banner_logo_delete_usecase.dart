import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/features/organization_settings/data/models/uploadHomeImageLogo/UploadHomeImageLogoResponse.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../repositories/organization_setting_repository.dart';



class InstituteHomeBannerLogoDeleteUsecase
    implements UseCase<SignupResponse, String> {

final OrganizationSettingRepository repository;
InstituteHomeBannerLogoDeleteUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      String params) async {
    return await repository.deleteHomeBannerLogoImage(params);
  }
}

