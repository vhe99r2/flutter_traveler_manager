import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_source_usecase.dart';

import '../../../source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';

sealed class CollectionMoveThisItemEvent {}

class CollectionMoveThisItemGetDataEvent extends CollectionMoveThisItemEvent {
  CollectionMoveThisItemGetDataEvent();
}

class GetcollectionMoveThisItemSourceEntityListDataEvent
    extends CollectionMoveThisItemEvent {
  GetcollectionMoveThisItemSourceEntityListDataEvent();
}

class CollectionMoveThisLocationDataEvent extends CollectionMoveThisItemEvent {
   CollectionMoveThisLocationDataEvent();
}

class CreateCollectionMoveThisItemEvent extends CollectionMoveThisItemEvent {
  final CreateCollectionMoveThisItemParams params;
  CreateCollectionMoveThisItemEvent(this.params);
}

class UpdateCollectionMoveThisItemEvent extends CollectionMoveThisItemEvent {
  final CreateCollectionMoveThisItemParams params;
  final int updateId;
  UpdateCollectionMoveThisItemEvent(this.params, this.updateId);
}

class DeleteCollectionMoveThisItemEvent extends CollectionMoveThisItemEvent {
  final int deleteId;
  DeleteCollectionMoveThisItemEvent(this.deleteId);
}

class UpdateEntityEvent extends CollectionMoveThisItemEvent {
  final CreateSourceEntityParams params;
  final int updateId;
  UpdateEntityEvent(this.params, this.updateId);
}


class CreateEntityEvent extends CollectionMoveThisItemEvent {
  final CreateSourceEntityParams params;
  CreateEntityEvent(this.params);
}
