import 'dart:io';

import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

abstract class CollectionMediaDetailEvent {}

class AddFileEvent extends CollectionMediaDetailEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends CollectionMediaDetailEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class ToggleViewEvent extends CollectionMediaDetailEvent {}

class UpdateFilesEvent extends CollectionMediaDetailEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class DeleteFilesEvent extends CollectionMediaDetailEvent {
  final OrganizationCollectionImages deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
