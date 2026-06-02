import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';

sealed class CollectionAcquisitionState {}

final class CollectionAcquisitionInitial extends CollectionAcquisitionState {}

final class CollectionAcquisitionLoading extends CollectionAcquisitionState {}

final class CollectionAcquisitionSuccess extends CollectionAcquisitionState {
  final List<CollectionAcquisitionDataItems> response;
  CollectionAcquisitionSuccess(this.response);
}

final class CreateCollectionAcquisitionSuccess
    extends CollectionAcquisitionState {
  final CollectionAcquisitionDataItems createdData;
  CreateCollectionAcquisitionSuccess(this.createdData);
}

final class UpadteCollectionAcquisitionSuccess
    extends CollectionAcquisitionState {
  final CollectionAcquisitionDataItems updatedData;
  final int updateId;
  UpadteCollectionAcquisitionSuccess(this.updatedData, this.updateId);
}

final class DeleteCollectionAcquisitionSuccess
    extends CollectionAcquisitionState {
  final int deleteId;

  DeleteCollectionAcquisitionSuccess(this.deleteId);
}

final class CollectionAcquisitionFail extends CollectionAcquisitionState {
  final Failure failure;
  CollectionAcquisitionFail(this.failure);
  @override
  List<Object> get props => [failure];
}
