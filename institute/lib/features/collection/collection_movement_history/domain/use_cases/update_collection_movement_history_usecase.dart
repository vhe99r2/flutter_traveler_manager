import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/repositories/collection_movement_history_repository.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/create_collection_movement_history_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateMovementHistoryUsecase
    implements
        UseCase<CreateCollectionMovementHistoryResponse,
            UpdateMovementHistoryParams> {
  final CollectionMovementHistoryRepository repository;
  UpdateMovementHistoryUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>> call(
      UpdateMovementHistoryParams params) async {
    return await repository.updateMovementHistory(
        params.updatedData, params.updateId);
  }
}

class UpdateMovementHistoryParams {
  final CreateCollectionMovementHistoryParams updatedData;
  final int updateId;
  UpdateMovementHistoryParams(
      {required this.updatedData, required this.updateId});
}
