import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';

sealed class CollectionAcquisitionEvent {}

class CollectionAcquisitionGetDataEvent extends CollectionAcquisitionEvent {
  CollectionAcquisitionGetDataEvent();
}

class CreateCollectionAcquisitionEvent extends CollectionAcquisitionEvent {
  final CreateCollectionAcquisitionParams params;
  CreateCollectionAcquisitionEvent(this.params);
}

class UpdateCollectionAcquisitionEvent extends CollectionAcquisitionEvent {
  final CreateCollectionAcquisitionParams params;
  final int updateId;
  UpdateCollectionAcquisitionEvent(this.params, this.updateId);
}

class DeleteCollectionAcquisitionEvent extends CollectionAcquisitionEvent {
  final int deleteId;
  DeleteCollectionAcquisitionEvent(this.deleteId);
}
