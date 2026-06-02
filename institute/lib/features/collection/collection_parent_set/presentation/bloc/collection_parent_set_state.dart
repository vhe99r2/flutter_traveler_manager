part of 'collection_parent_set_bloc.dart';

@immutable
sealed class CollectionParentSetState {}

final class CollectionParentSetInitial extends CollectionParentSetState {}

final class ParentSetListLoading extends CollectionParentSetState {}

final class ParentSetListSuccess extends CollectionParentSetState {
  final List<ParentSetListDataItem> response;
  ParentSetListSuccess(this.response);
}

final class CreateParentSetSuccess extends CollectionParentSetState {
  final ParentSetListDataItem createdData;
  CreateParentSetSuccess(this.createdData);
}

final class ParentSetListFail extends CollectionParentSetState {
  final Failure failure;
  ParentSetListFail(this.failure);
  @override
  List<Object> get props => [failure];
}
