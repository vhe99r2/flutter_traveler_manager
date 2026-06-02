import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/repositories/collection_condition_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/CollectionConditionListResponse.dart';

class GetCollectionConditionListUsecase
    implements
        UseCase<CollectionConditionListResponse, CollectionCommonListParams> {
  final CollectionConditionRepository repository;
  GetCollectionConditionListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionConditionListResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionCondition(params);
  }
}
