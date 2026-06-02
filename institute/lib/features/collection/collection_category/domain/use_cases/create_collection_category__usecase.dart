import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/createCategory/CreateCollectionCategoryResponse.dart';

class CreateCollectionCategoryUseCase
    implements
        UseCase<CreateCollectionCategoryResponse,
            CreateCollectionCategoryParams> {
  final CollectionCategoryRepository repository;
  CreateCollectionCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionCategoryResponse>> call(
      CreateCollectionCategoryParams params) async {
    return await repository.createCollectionCategory(params);
  }
}

class CreateCollectionCategoryParams extends Equatable {
  final String category;
  const CreateCollectionCategoryParams({required this.category});

  Map<String, dynamic> toJson() => {
        "category": category,
      };

  @override
  List<Object?> get props => [category];
}
