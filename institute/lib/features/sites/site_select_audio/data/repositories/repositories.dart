import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/Site_get_voice_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/site_select_audio/upload_select_audio_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/usecases/update_audio_name_param_usecase.dart';
import '../models/fetch_org_audio_response.dart';
import '../models/site_select_audio/delete_audio.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _UploadDataSourceChooser = Future<UploadSelectAudioResponse> Function();
typedef _GetDataSourceChooser = Future<SiteGetVoiceResponse> Function();
typedef _FetchOrgAudioDataSourceChooser = Future<FetchOrgAudioResponse> Function();
typedef _UpdateAudioNameDataSourceChooser = Future<UpdateAudioNameResponse> Function();
typedef _DeleteAudioDataSourceChooser = Future<DeleteAudioResponse> Function();
class SiteSelectAudioRepositoryImpl implements SiteSelectAudioRepository {
  final SiteSelectAudioRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteSelectAudioRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, UploadSelectAudioResponse>> onSubmit(
      UploadAudioParams params) async {
    if (await networkInfo.isConnected) {
      return await _uploadSelectAudio(() {
        return remoteDataSource.uploadSelectAudio(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UploadSelectAudioResponse>> _uploadSelectAudio(
    _UploadDataSourceChooser getDataSource,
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
  Future<Either<Failure, UploadSelectAudioResponse>> generateTextToSpeech(
      GenerateTextToSpeechSiteSelectAudioParams params) async {
    if (await networkInfo.isConnected) {
      return await _generateTextToSpeechSiteSelectAudio(() {
        return remoteDataSource.generateTextToSpeechSiteSelectAudio(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UploadSelectAudioResponse>>
      _generateTextToSpeechSiteSelectAudio(
    _UploadDataSourceChooser getDataSource,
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

  Future<Either<Failure, SiteGetVoiceResponse>> _getVoiceTmoSite(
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
  Future<Either<Failure, SiteGetVoiceResponse>> onGetVoiceTmoSite() async {
    if (await networkInfo.isConnected) {
      return await _getVoiceTmoSite(() {
        return remoteDataSource.getVoiceTmoSite();
      });
    } else {
    
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, FetchOrgAudioResponse>> fetchOrgAudio() async {
    if (await networkInfo.isConnected) {
      return await _fetchOrgAudio(() {
        return remoteDataSource.fetchOrgAudio();
      });
    } else {
  
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, FetchOrgAudioResponse>> _fetchOrgAudio(
      _FetchOrgAudioDataSourceChooser getDataSource,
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
          "No internet connection. Please check and try again."));
    }
  }

  @override
  Future<Either<Failure, UpdateAudioNameResponse>> updateAudioName(
      UpdateAudioNameParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateAudioName(() {
        return remoteDataSource.updateAudioName(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UpdateAudioNameResponse>> _updateAudioName(
      _UpdateAudioNameDataSourceChooser getDataSource,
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
          "No internet connection. Please check and try again."));
    }
  }
  @override
  Future<Either<Failure, DeleteAudioResponse>> deleteAudio(DeleteAudioParams params) async {
    if (await networkInfo.isConnected) {
      return await _deleteAudio(() {
        return remoteDataSource.deleteAudio(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, DeleteAudioResponse>> _deleteAudio(
      _DeleteAudioDataSourceChooser getDataSource,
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
          "No internet connection. Please check and try again."));
    }
  }
}
