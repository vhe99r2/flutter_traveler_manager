import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/create_condition/CreateCollectionConditionResponse.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/CollectionConditionListResponse.dart';
import '../use_cases/create_collection_condition_usecase.dart';

abstract class CollectionConditionRepository {
  Future<Either<Failure, CollectionConditionListResponse>>
      getCollectionCondition(CollectionCommonListParams params);
  Future<Either<Failure, CreateCollectionConditionResponse>>
      createCollectionCondition(CreateCollectionConditionParams params);
  Future<Either<Failure, CreateCollectionConditionResponse>> updateCondition(
      UpdateCollectionConditionParams params, int updateId);
  Future<Either<Failure, CreateCollectionConditionResponse>> deleteCondition(
      int deleteId);
}
