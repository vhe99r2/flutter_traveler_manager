import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/repositories/collection_movement_history_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetCollectionMovementHistoryUsecase
    implements
        UseCase<CollectionMovementHistoryResponse,
            GetCollectionMovementHistoryParams> {
  final CollectionMovementHistoryRepository repository;
  GetCollectionMovementHistoryUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionMovementHistoryResponse>> call(
      GetCollectionMovementHistoryParams params) async {
    return await repository.getCollectionMovementHistory(params);
  }
}

class GetCollectionMovementHistoryParams extends Equatable {
  final int? collectionId;
  final int? childCollectionId;
  const GetCollectionMovementHistoryParams(
      {required this.collectionId, required this.childCollectionId});

  Map<String, dynamic> toJson() =>
      {"collection_id": childCollectionId!=null?childCollectionId==collectionId?collectionId:null:collectionId, "child_collection_id": childCollectionId};

  @override
  List<Object?> get props => [collectionId, childCollectionId];
}
