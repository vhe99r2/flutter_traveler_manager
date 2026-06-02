part of 'organization_data_bloc.dart';

@immutable
sealed class OrganizationDataState {}

final class OrganizationDataInitial extends OrganizationDataState {
}

final class OrganizationDataLoading extends OrganizationDataState {
}

final class GenerateFileSuccess extends OrganizationDataState {
  final ExportDataResponse response;
  GenerateFileSuccess(this.response);
}

final class AddEditMethodSuccess extends OrganizationDataState {
  final AddInOutMethodResponse response;
  AddEditMethodSuccess(this.response);
}


final class OrganizationItemInOutMethodeSuccess extends OrganizationDataState {
  final List<CollectionMoveThisItemDataItems> response;
  OrganizationItemInOutMethodeSuccess(this.response);
}

final class DownloadFileSuccess extends OrganizationDataState {
  final String response;
  DownloadFileSuccess(this.response);
}

final class OrganizationDataExportFail extends OrganizationDataState {
  final Failure failure;
  OrganizationDataExportFail(this.failure);
  @override
  List<Object> get props => [failure];
}