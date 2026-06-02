import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_settings/data/data_sources/organization_setting_remote_data_source.dart';
import 'package:tmo_institution/features/organization_settings/data/models/CreateUserEmailBodyResponse.dart';
import 'package:tmo_institution/features/organization_settings/data/models/uploadHomeImageLogo/UploadHomeImageLogoResponse.dart';
import 'package:tmo_institution/features/organization_settings/domain/repositories/organization_setting_repository.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/institute_home_banner_logo_upload_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/update_city_country_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../models/orgDescription/CreateOrganizationDescriptionResponse.dart';

typedef _DataSourceChooser = Future<CreateUserEmailBodyResponse> Function();
typedef _DataDescriptionSourceChooser = Future<CreateOrganizationDescriptionResponse> Function();
typedef _UploadHomeLogoDataSourceChooser = Future<UploadHomeImageLogoResponse> Function();
typedef _DataDeleteSourceChooser = Future<SignupResponse> Function();

class OrganizationSettingRepositoryImpl
    implements OrganizationSettingRepository {
  final OrganizationSettingRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OrganizationSettingRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CreateUserEmailBodyResponse>> _createUserEmail(
      _DataSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreateUserEmailBodyResponse>> createUserEmail(
      String params) async {
    if (await networkInfo.isConnected) {
      return await _createUserEmail(() {
        return remoteDataSource.createUserEmailBody(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, UploadHomeImageLogoResponse>> uploadHomeLogoImage(
      HomeBannerImageLogoParams param) async {
    if (await networkInfo.isConnected) {
      return await _uploadHomeImageLogo(() {
        return remoteDataSource.uploadHomeBannerImageLogo(param);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, UploadHomeImageLogoResponse>> _uploadHomeImageLogo(
      _UploadHomeLogoDataSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreateUserEmailBodyResponse>> getUserEmail() async {
    if (await networkInfo.isConnected) {
      return await _getUserEmail(() {
        return remoteDataSource.getUserEmailBody();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateUserEmailBodyResponse>> _getUserEmail(
      _DataSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please try again."));
    }
  }


  Future<Either<Failure, SignupResponse>> _deleteUserEmail(
      _DataDeleteSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please try again."));
    }
  }


  Future<Either<Failure, SignupResponse>> _deleteOrgDescription(
      _DataDeleteSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please try again."));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> deleteHomeBannerLogoImage(String param) async{
    if (await networkInfo.isConnected) {
      return await _deleteUserEmail(() {
        return remoteDataSource.deleteHomeBannerLogo(param);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> deleteUserEmailBody() async{
    if (await networkInfo.isConnected) {
      return await _deleteUserEmail(() {
        return remoteDataSource.deleteUserEmailBody();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }



  Future<Either<Failure, CreateOrganizationDescriptionResponse>> _createOrgDescription(
      _DataDescriptionSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, CreateOrganizationDescriptionResponse>> createOrganizationDescription(String description) async {
    if (await networkInfo.isConnected) {
      return await _createOrgDescription(() {
        return remoteDataSource.createOrganizationDescription(description);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> deleteOrgDescription() async{
    if (await networkInfo.isConnected) {
      return await _deleteOrgDescription(() {
        return remoteDataSource.deleteDescription();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, CreateOrganizationDescriptionResponse>> _getOrgDescription(
      _DataDescriptionSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please try again."));
    }
  }

  @override
  Future<Either<Failure, CreateOrganizationDescriptionResponse>> getOrgDescription() async{
    if (await networkInfo.isConnected) {
      return await _getOrgDescription(() {
        return remoteDataSource.getOrgDescription();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SignupResponse>> updateCityCountry(UpdateCityCountryParams param) async{
    if (await networkInfo.isConnected) {
      return await _updateCityCountry(() {
        return remoteDataSource.updateCityCountry(param);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, SignupResponse>> _updateCityCountry(
      _DataDeleteSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please try again."));
    }
  }
}