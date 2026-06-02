part of 'collection_category_bloc.dart';

@immutable
sealed class CollectionCategoryEvent {}

class GetCategoryListDataEvent extends CollectionCategoryEvent {
  GetCategoryListDataEvent();
}

class CreateCategoryEvent extends CollectionCategoryEvent {
  final CreateCollectionCategoryParams params;
  CreateCategoryEvent(this.params);
}

class UpdateCategoryEvent extends CollectionCategoryEvent {
  final CreateCollectionCategoryParams params;
  final int updateId;
  UpdateCategoryEvent(this.params, this.updateId);
}

class DeleteCategoryEvent extends CollectionCategoryEvent {
  final int deleteId;
  DeleteCategoryEvent(this.deleteId);
}
