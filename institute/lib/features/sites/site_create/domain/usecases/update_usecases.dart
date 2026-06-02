import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_create/domain/repositories/repositories.dart';

class UpdateSiteCreateUsecase
    implements UseCase<SignupResponse, UpdateSiteCreateParams> {
  final SiteCreateRepository repository;
  UpdateSiteCreateUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(UpdateSiteCreateParams params) {
    return repository.onUpdate(params);
  }
}

class UpdateSiteCreateParams {
  final String name;

  UpdateSiteCreateParams({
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
