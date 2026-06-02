import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/data/models/connection_response.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

abstract class HomeInvitationsRepository {
  Future<Either<Failure, GetHomeInvitationsResponse>> onGetHomeInvitations(
      GetHomeInvitationsParams params);
  Future<Either<Failure, ConnectionData>> onAcceptRejectHomeInvitations(
      AcceptRejectHomeInvitationsParams params);
}
