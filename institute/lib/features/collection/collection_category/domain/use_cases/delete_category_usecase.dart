import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCollectionCategoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteCategoryUsecase
    implements UseCase<CreateCollectionCategoryResponse, DeleteCategoryParams> {
  final CollectionCategoryRepository repository;
  DeleteCategoryUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionCategoryResponse>> call(
      DeleteCategoryParams params) async {
    return await repository.deleteCategory(params.deleteId);
  }
}

class DeleteCategoryParams {
  final int deleteId;
  DeleteCategoryParams({required this.deleteId});
}
