import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/check_name/CheckSiteNameResponse.dart';
// import 'package:tmo_institution/features/sites/site_create/data/models/region_level/Region_level_response.dart';
import 'package:tmo_institution/features/sites/site_create/domain/repositories/repositories.dart';

import '../../data/models/region_level/region_level_response.dart';

class GetRegionLevelUsecases
    implements UseCase<RegionLevelResponse, NoParams> {
  final SiteCreateRepository repository;
  GetRegionLevelUsecases(this.repository);

  @override
  Future<Either<Failure, RegionLevelResponse>> call(
      NoParams params) {
    return repository.getRegionLevel();
  }
}

