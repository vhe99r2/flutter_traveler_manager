import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCollectionCategoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/CollectionCategoryListResponse.dart';
import '../use_cases/create_collection_category__usecase.dart';

abstract class CollectionCategoryRepository {
  Future<Either<Failure, CollectionCategoryListResponse>> getCollectionCategory(
      CollectionCommonListParams params);
  Future<Either<Failure, CreateCollectionCategoryResponse>>
      createCollectionCategory(CreateCollectionCategoryParams params);
  Future<Either<Failure, CreateCollectionCategoryResponse>> updateCategory(
      CreateCollectionCategoryParams params, int updateId);
  Future<Either<Failure, CreateCollectionCategoryResponse>> deleteCategory(
      int deleteId);
}
