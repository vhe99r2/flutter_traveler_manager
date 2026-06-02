part of 'collection_owner_bloc.dart';

@immutable
sealed class CollectionOwnerState {}

final class CollectionOwnerInitial extends CollectionOwnerState {}

final class CollectionOwnerLoading extends CollectionOwnerState {}

final class CollectionOwnerSuccess extends CollectionOwnerState {
  final List<CollectionOwnerDataItems> response;
  CollectionOwnerSuccess(this.response);
}

final class CreateCollectionOwnerSuccess extends CollectionOwnerState {
  final CollectionOwnerDataItems createdData;
  CreateCollectionOwnerSuccess(this.createdData);
}

final class UpadteCollectionOwnerSuccess extends CollectionOwnerState {
  final CollectionOwnerDataItems updatedData;
  final int updateId;
  UpadteCollectionOwnerSuccess(this.updatedData, this.updateId);
}

final class DeleteCollectionOwnerSuccess extends CollectionOwnerState {
  final int deleteId;

  DeleteCollectionOwnerSuccess(this.deleteId);
}

final class CollectionOwnerFail extends CollectionOwnerState {
  final Failure failure;
  CollectionOwnerFail(this.failure);
  @override
  List<Object> get props => [failure];
}
