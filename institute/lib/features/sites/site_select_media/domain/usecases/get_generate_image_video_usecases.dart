import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/ImageToVideoConvertReponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

class GenerateImageVideoSelectMediaUsecase implements UseCase<ImageToVideoConvertReponse, GenerateImageVideoSelectMediaParams> {
  final SiteSelectMediaRepository repository;
  GenerateImageVideoSelectMediaUsecase(this.repository);

  @override
  Future<Either<Failure, ImageToVideoConvertReponse>> call(
      GenerateImageVideoSelectMediaParams params) {
    return repository.onGenerateImageVideo(params);
  }
}

class GenerateImageVideoSelectMediaParams {
  final String promptText;
  final String promptImage;
  final int    collectionImageId;

  GenerateImageVideoSelectMediaParams(
      {required this.promptText, required this.promptImage, required this.collectionImageId});

  Map<String, dynamic> toJson() => {'promptText': promptText, 'promptImage': promptImage,'collection_image_id':collectionImageId};

  Future<FormData> toFormData() async {
    return FormData.fromMap({'promptText': promptText, 'promptImage': promptImage,'collection_image_id':collectionImageId});
  }

}
