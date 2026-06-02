import 'dart:io';

import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemDataItems.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';

abstract class OrganizationsAddItemState {}

class OrganizationsAddItemInitial extends OrganizationsAddItemState {}

class OrganizationsAddItemUpdated extends OrganizationsAddItemState {
  final bool isGrid;
  final List<File> selectedFiles;

  OrganizationsAddItemUpdated(
      {required this.isGrid, required this.selectedFiles});
}

class OrganizationsAddItemFailure extends OrganizationsAddItemState {
  final Failure failure;

  OrganizationsAddItemFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class OrganizationsAddItemLoading extends OrganizationsAddItemState {}

class AttachmenSuccess extends OrganizationsAddItemState {}

class GetOrganizationsAddItemSuccess extends OrganizationsAddItemState {
  final List<OrganizationsItemDataItem> connectedOrganizationsAddItemResponse;
  GetOrganizationsAddItemSuccess(
      {required this.connectedOrganizationsAddItemResponse});
}

class MediaFailure extends OrganizationsAddItemState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class GetConnectedTravelerFailure extends OrganizationsAddItemState {
  final Failure failure;

  GetConnectedTravelerFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
