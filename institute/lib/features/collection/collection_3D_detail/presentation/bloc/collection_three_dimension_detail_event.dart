import 'dart:io';

import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

abstract class CollectionThreeDimensionDetailEvent {}

class AddFileEvent extends CollectionThreeDimensionDetailEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends CollectionThreeDimensionDetailEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class ToggleViewEvent extends CollectionThreeDimensionDetailEvent {}

class UpdateFilesEvent extends CollectionThreeDimensionDetailEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class DeleteFilesEvent extends CollectionThreeDimensionDetailEvent {
  final OrganizationCollectionImages deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
