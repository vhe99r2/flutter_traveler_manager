import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/repositories/repositories.dart';

class SiteMediaItemsUsecase
    implements UseCase<SignupResponse, CreateSiteMediaItemsParams> {
  final SiteMediaItemsRepository repository;
  SiteMediaItemsUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      CreateSiteMediaItemsParams params) {
    return repository.onSubmit(params);
  }
}

class CreateSiteMediaItemsParams {
  final String name;

  CreateSiteMediaItemsParams({
    required this.name,
  });

  Future<Map<String, dynamic>> toJson() async {
    final Map<String, dynamic> json = {
      'name': name,
    };

    return json;
  }

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'name': name,
    });
  }
}
