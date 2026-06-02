import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/create_tmo_site_response.dart';
import 'package:tmo_institution/features/sites/site_message/domain/repositories/repositories.dart';

class UpdateSiteMessageUsecase
    implements UseCase<CreateTmoSiteResponse, CreateSiteParams> {
  final SiteMessageRepository repository;
  UpdateSiteMessageUsecase(this.repository);

  @override
  Future<Either<Failure, CreateTmoSiteResponse>> call(CreateSiteParams params) {
    return repository.onUpdate(params);
  }
}

class UpdateSiteMessageParams {
  final String name;

  UpdateSiteMessageParams({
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
