part of 'collection_owner_bloc.dart';

@immutable
sealed class CollectionOwnerEvent {}

class CollectionOwnerGetDataEvent extends CollectionOwnerEvent {
  CollectionOwnerGetDataEvent();
}

class CreateCollectionOwnerEvent extends CollectionOwnerEvent {
  final CreateCollectionOwnerParams params;
  CreateCollectionOwnerEvent(this.params);
}

class UpdateCollectionOwnerEvent extends CollectionOwnerEvent {
  final CreateCollectionOwnerParams params;
  final int updateId;
  UpdateCollectionOwnerEvent(this.params, this.updateId);
}

class DeleteCollectionOwnerEvent extends CollectionOwnerEvent {
  final int deleteId;
  DeleteCollectionOwnerEvent(this.deleteId);
}
