import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/repositories/collection_condition_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';
import '../../data/models/create_condition/CreateCollectionConditionResponse.dart';

class CreateCollectionConditionUseCase
    implements
        UseCase<CreateCollectionConditionResponse,
            CreateCollectionConditionParams> {
  final CollectionConditionRepository repository;
  CreateCollectionConditionUseCase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionConditionResponse>> call(
      CreateCollectionConditionParams params) async {
    return await repository.createCollectionCondition(params);
  }
}

class CreateCollectionConditionParams extends Equatable {
  final String condition;
  const CreateCollectionConditionParams({required this.condition});

  Map<String, dynamic> toJson() => {
        "name": condition,
      };

  @override
  List<Object?> get props => [condition];
}

class UpdateCollectionConditionParams extends Equatable {
  final String condition;
  const UpdateCollectionConditionParams({required this.condition});

  Map<String, dynamic> toJson() => {
        "name": condition,
      };

  @override
  List<Object?> get props => [condition];
}
