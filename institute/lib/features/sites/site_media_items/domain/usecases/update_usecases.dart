import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/repositories/repositories.dart';

class UpdateSiteMediaItemsUsecase
    implements UseCase<SignupResponse, UpdateSiteMediaItemsParams> {
  final SiteMediaItemsRepository repository;
  UpdateSiteMediaItemsUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      UpdateSiteMediaItemsParams params) {
    return repository.onUpdate(params);
  }
}

class UpdateSiteMediaItemsParams {
  final String name;

  UpdateSiteMediaItemsParams({
    required this.name,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
      };

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'name': name,
    });
  }
}
