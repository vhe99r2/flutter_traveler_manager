import 'dart:io';

import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';

abstract class HomeInvitationsEvent {}

class AddFileEvent extends HomeInvitationsEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends HomeInvitationsEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class ToggleViewEvent extends HomeInvitationsEvent {}

class GetHomeInvitationsEvent extends HomeInvitationsEvent {
  final GetHomeInvitationsParams invitationsParams;
  GetHomeInvitationsEvent(this.invitationsParams);
  @override
  List<Object?> get props => [invitationsParams];
}

class AcceptRejectEvent extends HomeInvitationsEvent {
  final AcceptRejectHomeInvitationsParams acceptRejectEvent;
  AcceptRejectEvent(this.acceptRejectEvent);
  @override
  List<Object?> get props => [acceptRejectEvent];
}
