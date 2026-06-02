part of 'collection_media_bloc.dart';

abstract class CollectionMediaState {}

class CollectionMediaInitial extends CollectionMediaState {}

class CollectionMediaUpdated extends CollectionMediaState {
  final bool isGrid;
  final List<File> selectedFiles;
  final List<OrganizationCollectionImages> organizationCollectionImages;
  CollectionMediaUpdated(
      {required this.isGrid,
      required this.selectedFiles,
      required this.organizationCollectionImages});
}

class CollectionMediaLoading extends CollectionMediaState {}

class CollectionMediaSuccess extends CollectionMediaState {}

class CollectionMediaDeleteSuccess extends CollectionMediaState {
  final OrganizationCollectionImages deleteFile;
  CollectionMediaDeleteSuccess(this.deleteFile);

  @override
  List<Object?> get props => [deleteFile];
}

class CollectionAddPhotoMediaSuccess extends CollectionMediaState {
  //
  final AddPhotoResponse addPhotoResponse;
  CollectionAddPhotoMediaSuccess({required this.addPhotoResponse});
}

class CollectionMediaFailure extends CollectionMediaState {
  final Failure failure;

  CollectionMediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
