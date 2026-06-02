import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/create_condition/CreateCollectionConditionResponse.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/repositories/collection_condition_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteConditionUsecase
    implements
        UseCase<CreateCollectionConditionResponse, DeleteConditionParams> {
  final CollectionConditionRepository repository;
  DeleteConditionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionConditionResponse>> call(
      DeleteConditionParams params) async {
    return await repository.deleteCondition(params.deleteId);
  }
}

class DeleteConditionParams {
  final int deleteId;
  DeleteConditionParams({required this.deleteId});
}
