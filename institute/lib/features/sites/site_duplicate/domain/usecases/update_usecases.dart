import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/site_message/create_tmo_site_response.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/repositories/repositories.dart';

import '../../data/models/create_duplicate_tmo_site_response.dart';

class UpdateSiteDuplicateUsecase
    implements
        UseCase<CreateDuplicateTmoSiteResponse, CreateDuplicateSiteParams> {
  final SiteDuplicateRepository repository;
  UpdateSiteDuplicateUsecase(this.repository);

  @override
  Future<Either<Failure, CreateDuplicateTmoSiteResponse>> call(
      CreateDuplicateSiteParams params) {
    return repository.onSubmit(params);
  }
}

class UpdateSiteDuplicateParams {
  final String name;

  UpdateSiteDuplicateParams({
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
