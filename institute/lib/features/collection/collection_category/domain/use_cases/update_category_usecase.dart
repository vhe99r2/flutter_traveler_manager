import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCollectionCategoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/create_collection_category__usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateCategoryUsecase
    implements UseCase<CreateCollectionCategoryResponse, UpdateCategoryParams> {
  final CollectionCategoryRepository repository;
  UpdateCategoryUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionCategoryResponse>> call(
      UpdateCategoryParams params) async {
    return await repository.updateCategory(params.updatedData, params.updateId);
  }
}

class UpdateCategoryParams {
  final CreateCollectionCategoryParams updatedData;
  final int updateId;
  UpdateCategoryParams({required this.updatedData, required this.updateId});
}
