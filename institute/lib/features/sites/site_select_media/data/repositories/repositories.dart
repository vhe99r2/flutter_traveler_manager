import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/ImageToVideoConvertReponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteObjects.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Generate_image_site_select_media_detail_response%20copy.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_detail_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../models/OrganizationSiteVideosResponse.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _ImageToVideoConvertDataSourceChooser
    = Future<ImageToVideoConvertReponse> Function();

typedef _GenerateImageResponseDataSourceChooser
    = Future<GenerateImageSiteSelectMediaResponse> Function();

typedef _GetDataSourceChooser = Future<SiteSelectMediaDetailResponse>
    Function();
typedef _GetImagesDataSourceChooser = Future<OrganizationSiteImagesResponse>
    Function();
typedef _GetVideosDataSourceChooser = Future<OrganizationSiteVideosResponse>
    Function();
typedef _GetObjectsDataSourceChooser = Future<OrganizationSiteObjects>
    Function();

class SiteSelectMediaRepositoryImpl implements SiteSelectMediaRepository {
  final SiteSelectMediaRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteSelectMediaRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, GenerateImageSiteSelectMediaResponse>> onSubmit(
      CreateSiteSelectMediaParams params) async {
    if (await networkInfo.isConnected) {
      return await _getGenerateImageSiteSelectMedia(() {
        return remoteDataSource.getGenerateImageSiteSelectMedia(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, GenerateImageSiteSelectMediaResponse>>
      _getGenerateImageSiteSelectMedia(
    _GenerateImageResponseDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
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
  Future<Either<Failure, ImageToVideoConvertReponse>> onGenerateImageVideo(
      GenerateImageVideoSelectMediaParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateSiteSelectMedia(() {
        return remoteDataSource.getGenerateImageVdeoSiteSelectMedia(params);
      });
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ImageToVideoConvertReponse>> _updateSiteSelectMedia(
    _ImageToVideoConvertDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  Future<Either<Failure, SiteSelectMediaDetailResponse>>
      _getSiteSelectMediaDetail(
    _GetDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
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
  Future<Either<Failure, OrganizationSiteImagesResponse>>
      onGetSiteImages() async {
    if (await networkInfo.isConnected) {
      return await _getSiteImages(() {
        return remoteDataSource.getSiteImages();
      });
    } else {
    
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationSiteImagesResponse>> _getSiteImages(
    _GetImagesDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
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
  Future<Either<Failure, OrganizationSiteVideosResponse>> onGetSiteVideos() async {
    if (await networkInfo.isConnected) {
      return await _getSiteVideos(() {
        return remoteDataSource.getSiteVideos();
      });
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationSiteVideosResponse>> _getSiteVideos(
      _GetVideosDataSourceChooser getDataSource,
      ) async {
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
  Future<Either<Failure, OrganizationSiteObjects>> onGetSiteObjects() async {
    if (await networkInfo.isConnected) {
      return await _getSiteObjects(() {
        return remoteDataSource.getSiteObjects();
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, OrganizationSiteObjects>> _getSiteObjects(
    _GetObjectsDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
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
  Future<Either<Failure, SiteSelectMediaDetailResponse>>
      onGetSiteSelectMediaDetailId(int id) async {
    if (await networkInfo.isConnected) {
      return await _getSiteSelectMediaDetail(() {
        return remoteDataSource.getSiteSelectMediaDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

}
