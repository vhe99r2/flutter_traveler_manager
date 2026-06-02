part of 'organization_data_bloc.dart';

@immutable
sealed class OrganizationDataEvent {}

class GenerateFileEvent extends OrganizationDataEvent {
  final GenerateFileParams params;
   GenerateFileEvent(this.params);
}


class ItemInOutMethodeGetDataEvent extends OrganizationDataEvent {
  final String inOut;
  ItemInOutMethodeGetDataEvent(this.inOut);
}

class AddItemInOutMethodeDataEvent extends OrganizationDataEvent {
  final AddInOutMethodParams params;
  AddItemInOutMethodeDataEvent(this.params);
}

class DeleteItemInOutMethodeDataEvent extends OrganizationDataEvent {
  final int id;
  DeleteItemInOutMethodeDataEvent(this.id);
}

class DownloadFileEvent extends OrganizationDataEvent {
  final DownloadParams params;
  DownloadFileEvent(this.params);
}