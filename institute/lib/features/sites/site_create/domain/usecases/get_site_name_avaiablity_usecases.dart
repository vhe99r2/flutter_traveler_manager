import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/check_name/CheckSiteNameResponse.dart';
import 'package:tmo_institution/features/sites/site_create/domain/repositories/repositories.dart';

class GetSiteNameAvailabilityUsecases
    implements UseCase<CheckSiteNameResponse, CheckSiteNameParams> {
  final SiteCreateRepository repository;
  GetSiteNameAvailabilityUsecases(this.repository);

  @override
  Future<Either<Failure, CheckSiteNameResponse>> call(
      CheckSiteNameParams params) {
    return repository.onCheckSiteName(params);
  }
}

class CheckSiteNameParams {
  final String name;

  CheckSiteNameParams({
    required this.name,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'name': name,
    };
    return json;
  }
}
