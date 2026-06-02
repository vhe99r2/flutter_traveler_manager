import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/check_name/CheckSiteNameResponse.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_name_avaiablity_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/usecases.dart';

import '../../data/models/region_level/region_level_response.dart';
import '../usecases/update_usecases.dart';

abstract class SiteCreateRepository {
  Future<Either<Failure, SignupResponse>> onSubmit(
      CreateSiteCreateParams params);
  Future<Either<Failure, SiteCreateDetailResponse>> onGetSiteCreateDetailId(
      int id);
  Future<Either<Failure, SignupResponse>> onUpdate(
      UpdateSiteCreateParams params);
  Future<Either<Failure, CheckSiteNameResponse>> onCheckSiteName(
      CheckSiteNameParams params);
  Future<Either<Failure, RegionLevelResponse>> getRegionLevel();
}
