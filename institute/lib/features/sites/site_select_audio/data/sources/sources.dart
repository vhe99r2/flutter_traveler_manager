import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/Site_get_voice_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/site_select_audio/upload_select_audio_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../domain/usecases/update_audio_name_param_usecase.dart';
import '../models/fetch_org_audio_response.dart';
import '../models/site_select_audio/delete_audio.dart'; // Import this for AudioType

abstract class SiteSelectAudioRemoteDataSource {
  Future<UploadSelectAudioResponse> uploadSelectAudio(UploadAudioParams params);
  Future<UploadSelectAudioResponse> generateTextToSpeechSiteSelectAudio(
      GenerateTextToSpeechSiteSelectAudioParams params);
  Future<SiteGetVoiceResponse> getVoiceTmoSite();
  Future<FetchOrgAudioResponse> fetchOrgAudio();
  Future<UpdateAudioNameResponse> updateAudioName(UpdateAudioNameParams params);
  Future<DeleteAudioResponse> deleteAudio(DeleteAudioParams params);
}

class SiteSelectAudioRemoteDataSourceImpl
    implements SiteSelectAudioRemoteDataSource {
  final Dio client;
  SiteSelectAudioRemoteDataSourceImpl({required this.client});

  @override
  Future<UploadSelectAudioResponse> uploadSelectAudio(
      UploadAudioParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  $passData");
      final response =
          await client.post(EndPoints.uploadAudioTmoSite, data: passData);
      final responseData = UploadSelectAudioResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<UploadSelectAudioResponse> generateTextToSpeechSiteSelectAudio(
      GenerateTextToSpeechSiteSelectAudioParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.post(
          EndPoints.generateAudioConvertTextVoiceTmoSite,
          data: params.toJson());
      final responseData = UploadSelectAudioResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<SiteGetVoiceResponse> getVoiceTmoSite() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getVoiceTmoSite);
      final responseData = SiteGetVoiceResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<FetchOrgAudioResponse> fetchOrgAudio() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.fetchOrgAudio);
      final responseData = FetchOrgAudioResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
  @override
  Future<UpdateAudioNameResponse> updateAudioName(UpdateAudioNameParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateAudioName(updateId: params.audioId),
          data: params.toJson());

      final responseData = UpdateAudioNameResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
  @override
  Future<DeleteAudioResponse> deleteAudio(DeleteAudioParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete('/organization/org-audio/${params.audioId}');

      // final response = await client.delete(
      //   EndPoints.deleteOrgAudio(deleteId: params.audioId),
      // );
      final responseData = DeleteAudioResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
}
