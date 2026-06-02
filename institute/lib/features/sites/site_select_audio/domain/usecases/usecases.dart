import 'dart:io';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as path;
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/models/site_select_audio/upload_select_audio_response.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';

class UploadSelectAudioUsecase
    implements UseCase<UploadSelectAudioResponse, UploadAudioParams> {
  final SiteSelectAudioRepository repository;
  UploadSelectAudioUsecase(this.repository);

  @override
  Future<Either<Failure, UploadSelectAudioResponse>> call(
      UploadAudioParams params) {
    return repository.onSubmit(params);
  }
}

class UploadAudioParams {
  final File uploadAudio;

  UploadAudioParams({
    required this.uploadAudio,
  });

  Future<FormData> toFormData() async {
    String fileName = path.basename(uploadAudio.path);

    // Check for various audio formats
    String? mimeType;

    mimeType ??= uploadAudio.path.endsWith('.mp3')
        ? 'audio/mpeg'
        : uploadAudio.path.endsWith('.wav')
            ? 'audio/wav'
            : uploadAudio.path.endsWith('.m4a')
                ? 'audio/x-m4a' // Corrected MIME type for .m4a
                : uploadAudio.path.endsWith('.aac')
                    ? 'audio/aac'
                    : uploadAudio.path.endsWith('.ogg')
                        ? 'audio/ogg'
                        : uploadAudio.path.endsWith('.flac')
                            ? 'audio/flac'
                            : uploadAudio.path.endsWith('.webm')
                                ? 'audio/webm'
                                : uploadAudio.path.endsWith('.aiff')
                                    ? 'audio/aiff'
                                    : uploadAudio.path.endsWith('.amr')
                                        ? 'audio/amr'
                                        : uploadAudio.path.endsWith('.mid') ||
                                                uploadAudio.path
                                                    .endsWith('.midi')
                                            ? 'audio/midi'
                                            : uploadAudio.path.endsWith('.wma')
                                                ? 'audio/x-ms-wma'
                                                : uploadAudio.path
                                                        .endsWith('.opus')
                                                    ? 'audio/opus'
                                                    : uploadAudio.path
                                                            .endsWith('.3gp')
                                                        ? 'audio/3gpp'
                                                        : uploadAudio.path
                                                                .endsWith(
                                                                    '.3g2')
                                                            ? 'audio/3gpp2'
                                                            : 'application/octet-stream'; // Fallback

    // Create MultipartFile with correct MIME type
    MultipartFile multipartFile = await MultipartFile.fromFile(
      uploadAudio.path,
      filename: fileName,
      contentType: MediaType.parse(mimeType),
    );

    // Create FormData with the audio file
    return FormData.fromMap({
      'file': multipartFile,
    });
  }
}
