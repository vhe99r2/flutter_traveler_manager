import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/create_collection_movement_history_usecase.dart';

sealed class CollectionMovementHistoryEvent {}

class CollectionMovementHistoryGetDataEvent
    extends CollectionMovementHistoryEvent {
  CollectionMovementHistoryGetDataEvent();
}

class CreateCollectionMovementHistoryEvent
    extends CollectionMovementHistoryEvent {
  final CreateCollectionMovementHistoryParams params;
  CreateCollectionMovementHistoryEvent(this.params);
}

class UpdateCollectionMovementHistoryEvent
    extends CollectionMovementHistoryEvent {
  final CreateCollectionMovementHistoryParams params;
  final int updateId;
  UpdateCollectionMovementHistoryEvent(this.params, this.updateId);
}

class DeleteCollectionMovementHistoryEvent
    extends CollectionMovementHistoryEvent {
  final int deleteId;
  DeleteCollectionMovementHistoryEvent(this.deleteId);
}
