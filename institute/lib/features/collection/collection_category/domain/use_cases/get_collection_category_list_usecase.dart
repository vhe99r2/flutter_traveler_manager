import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/CollectionCategoryListResponse.dart';

class GetCollectionCategoryListUsecase
    implements
        UseCase<CollectionCategoryListResponse, CollectionCommonListParams> {
  final CollectionCategoryRepository repository;
  GetCollectionCategoryListUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionCategoryListResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getCollectionCategory(params);
  }
}
