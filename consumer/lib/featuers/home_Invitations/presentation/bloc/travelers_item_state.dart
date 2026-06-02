import 'dart:io';

import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/data/models/connection_response.dart';

abstract class HomeInvitationsState {}

class HomeInvitationsInitial extends HomeInvitationsState {}

class HomeInvitationsUpdated extends HomeInvitationsState {
  final bool isGrid;
  final List<File> selectedFiles;

  HomeInvitationsUpdated({required this.isGrid, required this.selectedFiles});
}

class HomeInvitationsFailure extends HomeInvitationsState {
  final Failure failure;

  HomeInvitationsFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class HomeInvitationsLoading extends HomeInvitationsState {}

class AcceptRejectHomeInvitationsSuccess extends HomeInvitationsState {
  final ConnectionData? connectionResponse;
  AcceptRejectHomeInvitationsSuccess({required this.connectionResponse});
}

class GetHomeInvitationsSuccess extends HomeInvitationsState {
  //
  final GetHomeInvitationsResponse getHomeInvitationsResponse;
  GetHomeInvitationsSuccess({required this.getHomeInvitationsResponse});
}

class MediaFailure extends HomeInvitationsState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
