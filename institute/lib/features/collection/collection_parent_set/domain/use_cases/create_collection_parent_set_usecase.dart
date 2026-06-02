import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/repositories/collection_parent_set_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/create_parent_set/CreateCollectionParentSetResponse.dart';

class CreateCollectionParentSetUseCase
    implements
        UseCase<CreateCollectionParentSetResponse,
            CreateCollectionParentSetParams> {
  final CollectionParentSetRepository repository;
  CreateCollectionParentSetUseCase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionParentSetResponse>> call(
      CreateCollectionParentSetParams params) async {
    return await repository.createCollectionParentSet(params);
  }
}

class CreateCollectionParentSetParams extends Equatable {
  final String condition;
  const CreateCollectionParentSetParams({required this.condition});

  Map<String, dynamic> toJson() => {
        "name": condition,
      };

  @override
  List<Object?> get props => [condition];
}
