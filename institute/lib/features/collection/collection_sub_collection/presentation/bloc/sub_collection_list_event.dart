part of 'sub_collection_list_bloc.dart';

@immutable
sealed class SubCollectionListEvent {}

class SubCollectionListGetDataEvent extends SubCollectionListEvent {
  SubCollectionListGetDataEvent();
}

class CreateSubCollectionListEvent extends SubCollectionListEvent {
  final CreateSubCollectionParams params;
  CreateSubCollectionListEvent(this.params);
}

class UpdateSubCollectionEvent extends SubCollectionListEvent {
  final UpdateSubCollectionParams params;
  final int updateId;
  UpdateSubCollectionEvent(this.params, this.updateId);
}

class DeleteSubCollectionEvent extends SubCollectionListEvent {
  final SubCollectionListDataItems params;
  final int deleteId;
  DeleteSubCollectionEvent(this.params, this.deleteId);
}
