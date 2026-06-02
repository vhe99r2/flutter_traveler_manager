import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/site_select_audio/upload_select_audio_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';

class GenerateTextToSpeechSiteSelectAudioUsecase
    implements
        UseCase<UploadSelectAudioResponse,
            GenerateTextToSpeechSiteSelectAudioParams> {
  final SiteSelectAudioRepository repository;
  GenerateTextToSpeechSiteSelectAudioUsecase(this.repository);

  @override
  Future<Either<Failure, UploadSelectAudioResponse>> call(
      GenerateTextToSpeechSiteSelectAudioParams params) {
    return repository.generateTextToSpeech(params);
  }
}

class GenerateTextToSpeechSiteSelectAudioParams {
  final String voiceId;
  final String text;
  final String language;

  GenerateTextToSpeechSiteSelectAudioParams({
    required this.voiceId,
    required this.text,
    required this.language,
  });

  Map<String, dynamic> toJson() => {
        'voiceId': voiceId,
        'text': text,
        'language': language,
      };

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'voiceId': voiceId,
      'text': text,
      'language': language,
    });
  }
}
