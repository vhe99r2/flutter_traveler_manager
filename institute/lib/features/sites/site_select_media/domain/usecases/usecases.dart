import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Generate_image_site_select_media_detail_response%20copy.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

class GenerateImageSiteSelectMediaUsecase
    implements
        UseCase<GenerateImageSiteSelectMediaResponse,
            CreateSiteSelectMediaParams> {
  final SiteSelectMediaRepository repository;
  GenerateImageSiteSelectMediaUsecase(this.repository);

  @override
  Future<Either<Failure, GenerateImageSiteSelectMediaResponse>> call(
      CreateSiteSelectMediaParams params) {
    return repository.onSubmit(params);
  }
}

class CreateSiteSelectMediaParams {
  final String prompt;

  CreateSiteSelectMediaParams({
    required this.prompt,
  });

  Map<String, dynamic> toJson() => {"prompt": prompt};

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'prompt': prompt,
    });
  }
}
