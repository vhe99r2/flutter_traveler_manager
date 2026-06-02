part of 'collection_condition_bloc.dart';

@immutable
sealed class CollectionConditionEvent {}

class GetConditionListDataEvent extends CollectionConditionEvent {
  GetConditionListDataEvent();
}

class CreateConditionEvent extends CollectionConditionEvent {
  final CreateCollectionConditionParams params;
  CreateConditionEvent(this.params);
}

class UpdateConditionEvent extends CollectionConditionEvent {
  final UpdateCollectionConditionParams params;
  final int updateId;
  UpdateConditionEvent(this.params, this.updateId);
}

class DeleteConditionEvent extends CollectionConditionEvent {
  final int deleteId;
  DeleteConditionEvent(this.deleteId);
}
