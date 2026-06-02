import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/repositories/repositories.dart';

class SiteEditImageDetailsUsecase
    implements
        UseCase<SignupResponse, EditImageDetailsSiteEditImageDetailsParams> {
  final SiteEditImageDetailsRepository repository;
  SiteEditImageDetailsUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(
      EditImageDetailsSiteEditImageDetailsParams params) {
    return repository.onSubmit(params);
  }
}

class EditImageDetailsSiteEditImageDetailsParams {
  final String name;

  EditImageDetailsSiteEditImageDetailsParams({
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
