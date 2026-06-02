import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/repositories/repositories.dart';

class UpdateSiteEditImageDetailsUsecase
    implements UseCase<SignupResponse, UpdateSiteEditImageDetailsParams> {
  final SiteEditImageDetailsRepository repository;
  UpdateSiteEditImageDetailsUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      UpdateSiteEditImageDetailsParams params) {
    return repository.onUpdate(params);
  }
}

class UpdateSiteEditImageDetailsParams {
  final String name;

  UpdateSiteEditImageDetailsParams({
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
