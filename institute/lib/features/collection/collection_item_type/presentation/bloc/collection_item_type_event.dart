part of 'collection_item_type_bloc.dart';

@immutable
sealed class CollectionItemTypeEvent {}

class GetItemTypeListDataEvent extends CollectionItemTypeEvent {
  GetItemTypeListDataEvent();
}

class CreateItemTypeEvent extends CollectionItemTypeEvent {
  final CreateCollectionItemTypeParams params;
  CreateItemTypeEvent(this.params);
}
