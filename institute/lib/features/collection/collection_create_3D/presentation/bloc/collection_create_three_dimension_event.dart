import 'dart:io';

import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

import '../../domain/usecases/update_photo_usecases.dart';

abstract class CollectionCreateThreeDimensionEvent {}

class AddFileEvent extends CollectionCreateThreeDimensionEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends CollectionCreateThreeDimensionEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class ToggleViewEvent extends CollectionCreateThreeDimensionEvent {}

class UpdateFilesForThreeDEvent extends CollectionCreateThreeDimensionEvent {
  final AddPhotoThreeDParams params;
  UpdateFilesForThreeDEvent(this.params);
  @override
  List<Object?> get props => [params];
}

class UpdateFilesTaskEvent extends CollectionCreateThreeDimensionEvent {
  final String taskId;
  UpdateFilesTaskEvent(this.taskId);
  @override
  List<Object?> get props => [taskId];
}

class DeleteFilesEvent extends CollectionCreateThreeDimensionEvent {
  final OrganizationCollectionImages deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
