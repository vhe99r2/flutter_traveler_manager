part of 'collection_parent_set_bloc.dart';

@immutable
sealed class CollectionParentSetEvent {}

class GetParentSetListDataEvent extends CollectionParentSetEvent {
  GetParentSetListDataEvent();
}

class CreateParentSetEvent extends CollectionParentSetEvent {
  final CreateCollectionParentSetParams params;
  CreateParentSetEvent(this.params);
}
