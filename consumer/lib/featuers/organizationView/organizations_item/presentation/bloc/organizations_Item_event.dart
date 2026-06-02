import 'dart:io';

abstract class OrganizationsItemEvent {}

class AddFileEvent extends OrganizationsItemEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends OrganizationsItemEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class GetOrganizationsItemEvent extends OrganizationsItemEvent {
  GetOrganizationsItemEvent();
}

class ToggleViewEvent extends OrganizationsItemEvent {}

class UpdateFilesEvent extends OrganizationsItemEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class DeleteFilesEvent extends OrganizationsItemEvent {
  final String deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
