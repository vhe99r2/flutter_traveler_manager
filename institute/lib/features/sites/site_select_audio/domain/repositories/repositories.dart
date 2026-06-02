import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/Site_get_voice_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/site_select_audio/upload_select_audio_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';

import '../../data/models/fetch_org_audio_response.dart';
import '../../data/models/site_select_audio/delete_audio.dart';
import '../usecases/update_audio_name_param_usecase.dart';

abstract class SiteSelectAudioRepository {
  Future<Either<Failure, UploadSelectAudioResponse>> onSubmit(
      UploadAudioParams params);
  Future<Either<Failure, SiteGetVoiceResponse>> onGetVoiceTmoSite();
  Future<Either<Failure, UploadSelectAudioResponse>> generateTextToSpeech(
      GenerateTextToSpeechSiteSelectAudioParams params);
  Future<Either<Failure, FetchOrgAudioResponse>> fetchOrgAudio();
  Future<Either<Failure, UpdateAudioNameResponse>> updateAudioName(
      UpdateAudioNameParams params);
  Future<Either<Failure, DeleteAudioResponse>> deleteAudio(DeleteAudioParams params);
}
