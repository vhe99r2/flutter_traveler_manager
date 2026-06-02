import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';

import '../../../../../core/error/failures.dart';
import '../../data/models/TmoSiteResponse.dart';

abstract class SiteItemRepository {
  Future<Either<Failure, TmoSiteResponse>> getSiteList(SiteListParams params);

  Future<Either<Failure, SignupResponse>> deleteSiteItem(String id);
  Future<Either<Failure, SignupResponse>> createDuplicateSite(String id);


}
