part of 'collection_attachment_bloc.dart';

abstract class CollectionAttachmentEvent {}

class AddFileEvent extends CollectionAttachmentEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends CollectionAttachmentEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class ToggleViewEvent extends CollectionAttachmentEvent {}

class UpdateFilesEvent extends CollectionAttachmentEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class DeleteFilesEvent extends CollectionAttachmentEvent {
  final OrganizationCollectionDocuments deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
