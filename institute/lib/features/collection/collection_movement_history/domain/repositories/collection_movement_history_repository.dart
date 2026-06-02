import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/create_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/get_collection_collection_movement_history_usecase.dart';
import '../../../../../core/error/failures.dart';

abstract class CollectionMovementHistoryRepository {
  Future<Either<Failure, CollectionMovementHistoryResponse>>
      getCollectionMovementHistory(GetCollectionMovementHistoryParams params);
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      createCollectionMovementHistory(
          CreateCollectionMovementHistoryParams params);
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      updateMovementHistory(
          CreateCollectionMovementHistoryParams params, int updateId);
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      deleteMovementHistory(int updateId);
}
