import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/repositories/collection_movement_history_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteMovementHistoryUsecase
    implements
        UseCase<CreateCollectionMovementHistoryResponse,
            DeleteMovementHistoryParams> {
  final CollectionMovementHistoryRepository repository;
  DeleteMovementHistoryUsecase(this.repository);

  @override
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>> call(
      DeleteMovementHistoryParams params) async {
    return await repository.deleteMovementHistory(params.deleteId);
  }
}

class DeleteMovementHistoryParams {
  final int deleteId;
  DeleteMovementHistoryParams({required this.deleteId});
}
