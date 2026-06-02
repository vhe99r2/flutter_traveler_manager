import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';

class UpdateAudioNameParams {
  final int audioId;
  final String audioFileName;

  UpdateAudioNameParams({
    required this.audioId,
    required this.audioFileName,
  });

  Map<String, dynamic> toJson() {
    return {
      'audio_file_name': audioFileName,
    };
  }
}

class UpdateAudioNameResponse {
  final String? message;
  final bool? success;
  final int? statusCode;

  UpdateAudioNameResponse({
    this.message,
    this.success,
    this.statusCode,
  });

  factory UpdateAudioNameResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAudioNameResponse(
      message: json['message'],
      success: json['success'],
      statusCode: json['statusCode'],
    );
  }
}

class UpdateAudioNameUsecase implements UseCase<UpdateAudioNameResponse, UpdateAudioNameParams> {
  final SiteSelectAudioRepository repository;

  UpdateAudioNameUsecase(this.repository);

  @override
  Future<Either<Failure, UpdateAudioNameResponse>> call(UpdateAudioNameParams params) async {
    return await repository.updateAudioName(params);
  }
}