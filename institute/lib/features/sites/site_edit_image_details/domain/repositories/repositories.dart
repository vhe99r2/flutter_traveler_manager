import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/models/site_message/site_edit_image_detail_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/usecases.dart';

import '../usecases/update_usecases.dart';

abstract class SiteEditImageDetailsRepository {
  Future<Either<Failure, SignupResponse>> onSubmit(
      EditImageDetailsSiteEditImageDetailsParams params);
  Future<Either<Failure, SiteEditImageDetailsDetailResponse>>
      onGetSiteEditImageDetailsDetailId(int id);
  Future<Either<Failure, SignupResponse>> onUpdate(
      UpdateSiteEditImageDetailsParams params);
}
