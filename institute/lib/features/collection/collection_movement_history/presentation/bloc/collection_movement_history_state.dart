import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryDataItems.dart';

sealed class CollectionMovementHistoryState {}

final class CollectionMovementHistoryInitial
    extends CollectionMovementHistoryState {}

final class CollectionMovementHistoryLoading
    extends CollectionMovementHistoryState {}

final class CollectionMovementHistorySuccess
    extends CollectionMovementHistoryState {
  final List<CollectionMovementHistoryDataItems> response;
  CollectionMovementHistorySuccess(this.response);
}

final class CreateCollectionMovementHistorySuccess
    extends CollectionMovementHistoryState {
  final CollectionMovementHistoryDataItems createdData;
  CreateCollectionMovementHistorySuccess(this.createdData);
}

final class UpadteCollectionMovementHistorySuccess
    extends CollectionMovementHistoryState {
  final CollectionMovementHistoryDataItems updatedData;
  final int updateId;
  UpadteCollectionMovementHistorySuccess(this.updatedData, this.updateId);
}

final class DeleteCollectionMovementHistorySuccess
    extends CollectionMovementHistoryState {
  final int deleteId;

  DeleteCollectionMovementHistorySuccess(this.deleteId);
}

final class CollectionMovementHistoryFail
    extends CollectionMovementHistoryState {
  final Failure failure;
  CollectionMovementHistoryFail(this.failure);
  @override
  List<Object> get props => [failure];
}
