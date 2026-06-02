import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/repositories/collection_item_type_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/CollectionItemTypeListResponse.dart';

class GetCollectionItemTypeListUsecase
    implements
        UseCase<CollectionItemTypeListResponse, CollectionCommonListParams> {
  final CollectionItemTypeRepository repository;
  GetCollectionItemTypeListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionItemTypeListResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionItemType(params);
  }
}
