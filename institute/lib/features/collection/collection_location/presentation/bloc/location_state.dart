part of 'location_bloc.dart';

abstract class LocationState extends Equatable {
  const LocationState();
  @override
  List<Object> get props => [];
}

class LocationInitialState extends LocationState {}

final class CollectionLocationLoading extends LocationState {}

final class CollectionLocationListSuccess extends LocationState {
  final List<CollectionLocationItems> response;
  const CollectionLocationListSuccess(this.response);
}

final class CreateCollectionLocationSuccess extends LocationState {
  final CollectionLocationItems createdData;
  const CreateCollectionLocationSuccess(this.createdData);
}

final class UpdateCollectionLocationSuccess extends LocationState {
  final CollectionLocationItems updatedData;
  final int updateId;
  const UpdateCollectionLocationSuccess(this.updatedData, this.updateId);
}

final class DeleteCollectionLocationSuccess extends LocationState {
  final int deletedId;
  const DeleteCollectionLocationSuccess(this.deletedId);
}

final class CollectionLocationFail extends LocationState {
  final Failure failure;
  const CollectionLocationFail(this.failure);
  @override
  List<Object> get props => [failure];
}
