import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/repositories/collection_parent_set_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/CollectionParentSetListResponse.dart';

class GetCollectionParentSetListUsecase
    implements
        UseCase<CollectionParentSetListResponse, CollectionCommonListParams> {
  final CollectionParentSetRepository repository;
  GetCollectionParentSetListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionParentSetListResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionParentSet(params);
  }
}
