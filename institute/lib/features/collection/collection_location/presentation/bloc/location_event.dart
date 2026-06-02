part of 'location_bloc.dart';

abstract class LocationEvent extends Equatable {
  const LocationEvent();
  @override
  List<Object> get props => [];
}

class CollectionLocationDataEvent extends LocationEvent {
  const CollectionLocationDataEvent();
}

class CreateCollectionLocationEvent extends LocationEvent {
  final CreateCollectionLocationParams params;
  const CreateCollectionLocationEvent(this.params);
}

class UpdateCollectionLocationEvent extends LocationEvent {
  final CreateCollectionLocationParams params;
  final int updateId;
  const UpdateCollectionLocationEvent(this.params, this.updateId);
}

class DeleteCollectionLocationEvent extends LocationEvent {
  final int deleteId;
  const DeleteCollectionLocationEvent(this.deleteId);
}
