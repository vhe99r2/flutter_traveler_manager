import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/create_condition/CreateCollectionConditionResponse.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/repositories/collection_condition_repository.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/create_collection_condition_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateConditionUsecase
    implements
        UseCase<CreateCollectionConditionResponse, UpdateConditionParams> {
  final CollectionConditionRepository repository;
  UpdateConditionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionConditionResponse>> call(
      UpdateConditionParams params) async {
    return await repository.updateCondition(
        params.updatedData, params.updateId);
  }
}

class UpdateConditionParams {
  final UpdateCollectionConditionParams updatedData;
  final int updateId;
  UpdateConditionParams({required this.updatedData, required this.updateId});
}
