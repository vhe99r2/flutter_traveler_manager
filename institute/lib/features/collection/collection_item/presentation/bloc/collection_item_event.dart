part of 'collection_item_bloc.dart';

abstract class CollectionItemEvent extends Equatable {
  const CollectionItemEvent();
  @override
  List<Object> get props => [];
}

class SubCollectionListGetDataEvent extends CollectionItemEvent {
  const SubCollectionListGetDataEvent();
}

class CreateSubCollectionListEvent extends CollectionItemEvent {
  final CreateSubCollectionParams params;
  const CreateSubCollectionListEvent(this.params);
}

class UpdateSubCollectionEvent extends CollectionItemEvent {
  final UpdateSubCollectionParams params;
  final int updateId;
  UpdateSubCollectionEvent(this.params, this.updateId);
}

class DeleteSubCollectionEvent extends CollectionItemEvent {
  final SubCollectionListDataItems params;
  final int deleteId;
  DeleteSubCollectionEvent(this.params, this.deleteId);
}

class CollectionFolderListGetDataEvent extends CollectionItemEvent {
  const CollectionFolderListGetDataEvent();
}

class CollectionListGetDataEvent extends CollectionItemEvent {
  const CollectionListGetDataEvent();
}

class CheckAccessPlanEvent extends CollectionItemEvent {
  const CheckAccessPlanEvent();
}

class CollectionDeleteDataEvent extends CollectionItemEvent {
  final String id;
  const CollectionDeleteDataEvent(this.id);
}
