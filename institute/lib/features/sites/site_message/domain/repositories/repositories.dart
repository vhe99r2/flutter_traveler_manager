import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/create_tmo_site_response.dart';

abstract class SiteMessageRepository {
  Future<Either<Failure, CreateTmoSiteResponse>> onSubmit(
      CreateSiteParams params);
  Future<Either<Failure, SiteCreateDetailResponse>> onGetSiteCreateDetail(
      int id);
  Future<Either<Failure, CreateTmoSiteResponse>> onUpdate(
      CreateSiteParams params);
}
