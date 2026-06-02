import 'dart:io';

import 'package:tmo/featuers/travelers_item/domain/usecases/get_connected_travelers_usecases.dart';

abstract class TravelersItemEvent {}

class AddFileEvent extends TravelersItemEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends TravelersItemEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class GetConnectedTravelerEvent extends TravelersItemEvent {
  GetConnectedTravelerEvent();
}

class ToggleViewEvent extends TravelersItemEvent {}

class UpdateFilesEvent extends TravelersItemEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class RemoveConnectionEvent extends TravelersItemEvent {
  final int removeId;
  RemoveConnectionEvent(this.removeId);
  @override
  List<Object?> get props => [removeId];
}
