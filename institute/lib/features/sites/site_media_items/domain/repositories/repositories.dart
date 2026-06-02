import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_Items_detail_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/usecases.dart';

abstract class SiteMediaItemsRepository {
  Future<Either<Failure, SignupResponse>> onSubmit(
      CreateSiteMediaItemsParams params);
  Future<Either<Failure, SiteMediaItemsDetailResponse>>
      onGetSiteMediaItemsDetailId(int id);
  Future<Either<Failure, SignupResponse>> onUpdate(
      UpdateSiteMediaItemsParams params);
  Future<Either<Failure, SignupResponse>> onDeleteTmoSitePhoto(int id);
}
