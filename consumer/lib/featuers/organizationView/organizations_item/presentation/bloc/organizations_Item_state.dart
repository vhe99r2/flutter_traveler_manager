import 'dart:io';

import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';

import '../../data/models/organizations_user/OrganizationsItemDataItems.dart';

abstract class OrganizationsItemState {}

class OrganizationsItemInitial extends OrganizationsItemState {}

class OrganizationsItemUpdated extends OrganizationsItemState {
  final bool isGrid;
  final List<File> selectedFiles;

  OrganizationsItemUpdated({required this.isGrid, required this.selectedFiles});
}

class OrganizationsItemFailure extends OrganizationsItemState {
  final Failure failure;

  OrganizationsItemFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class OrganizationsItemLoading extends OrganizationsItemState {}

class AttachmenSuccess extends OrganizationsItemState {}

class GetOrganizationsItemSuccess extends OrganizationsItemState {
  final List<OrganizationsItemDataItem> connectedOrganizationsItemResponse;
  GetOrganizationsItemSuccess(
      {required this.connectedOrganizationsItemResponse});
}

class MediaFailure extends OrganizationsItemState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class GetConnectedTravelerFailure extends OrganizationsItemState {
  final Failure failure;

  GetConnectedTravelerFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
