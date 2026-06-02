part of 'collection_item_type_bloc.dart';

@immutable
sealed class CollectionItemTypeState {}

final class CollectionItemTypeInitial extends CollectionItemTypeState {}

final class ItemTypeListLoading extends CollectionItemTypeState {}

final class ItemTypeListSuccess extends CollectionItemTypeState {
  final List<CollectionItemTypeListDataItem> response;
  ItemTypeListSuccess(this.response);
}

final class CreateItemTypeSuccess extends CollectionItemTypeState {
  final CollectionItemTypeListDataItem createdData;
  CreateItemTypeSuccess(this.createdData);
}

final class ItemTypeListFail extends CollectionItemTypeState {
  final Failure failure;
  ItemTypeListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
