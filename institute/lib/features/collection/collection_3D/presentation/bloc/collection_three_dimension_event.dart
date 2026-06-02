import 'dart:io';

import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

abstract class CollectionThreeDimensionEvent {}

class AddFileEvent extends CollectionThreeDimensionEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends CollectionThreeDimensionEvent {
  final OrganizationCollectionImages removeFile;

  RemoveFileEvent(this.removeFile);
}

class ToggleViewEvent extends CollectionThreeDimensionEvent {}

class UpdateFilesEvent extends CollectionThreeDimensionEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class Upload3dFilesEvent extends CollectionThreeDimensionEvent {
  final File newFile;
  Upload3dFilesEvent(this.newFile);
  @override
  List<Object?> get props => [newFile];
}

class DeleteFilesEvent extends CollectionThreeDimensionEvent {
  final OrganizationCollectionImages deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
