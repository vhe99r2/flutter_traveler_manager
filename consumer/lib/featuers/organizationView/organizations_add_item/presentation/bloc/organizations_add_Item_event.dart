import 'dart:io';

abstract class OrganizationsAddItemEvent {}

class AddFileEvent extends OrganizationsAddItemEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends OrganizationsAddItemEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class GetOrganizationsAddItemEvent extends OrganizationsAddItemEvent {
  GetOrganizationsAddItemEvent();
}

class ToggleViewEvent extends OrganizationsAddItemEvent {}

class UpdateFilesEvent extends OrganizationsAddItemEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class DeleteFilesEvent extends OrganizationsAddItemEvent {
  final String deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}
