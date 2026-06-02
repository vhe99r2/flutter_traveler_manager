import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_settings/data/models/CreateUserEmailBodyResponse.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/update_city_country_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/orgDescription/CreateOrganizationDescriptionResponse.dart';
import '../../data/models/uploadHomeImageLogo/UploadHomeImageLogoResponse.dart';
import '../use_cases/institute_home_banner_logo_upload_usecase.dart';

abstract class OrganizationSettingRepository {
  Future<Either<Failure, CreateUserEmailBodyResponse>> createUserEmail(
      String emailBody);
  Future<Either<Failure, CreateOrganizationDescriptionResponse>> createOrganizationDescription(
      String description);
  Future<Either<Failure, UploadHomeImageLogoResponse>> uploadHomeLogoImage(
      HomeBannerImageLogoParams param);
  Future<Either<Failure, CreateUserEmailBodyResponse>> getUserEmail();
  Future<Either<Failure,CreateOrganizationDescriptionResponse>>getOrgDescription();
  Future<Either<Failure, SignupResponse>> deleteUserEmailBody();
  Future<Either<Failure, SignupResponse>> deleteOrgDescription();
  Future<Either<Failure, SignupResponse>> deleteHomeBannerLogoImage(String param);
  Future<Either<Failure, SignupResponse>> updateCityCountry(UpdateCityCountryParams param);
}
