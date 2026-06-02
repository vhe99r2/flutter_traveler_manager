import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/Collection_response.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../../../../core/error/failures.dart';
import '../../data/models/check_plan_access/check_plan_access_response.dart';
import '../usecases/get_collection_list_usecase.dart';




abstract class CollectionItemRepository {
  Future<Either<Failure, CollectionResponse>> getCollectionList(
      CollectionListParams params);

  Future<Either<Failure, SignupResponse>> deleteCollectionItem(String id);
  Future<Either<Failure, CheckPlanAccessResponse>> checkPlanAccess(String type);
}
