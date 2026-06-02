import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/home_Invitations/data/models/connection_response.dart';
import 'package:tmo/featuers/home_Invitations/domain/repositories/repositories.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

class AcceptRejectHomeInvitationsUsecase
    implements UseCase<ConnectionData, AcceptRejectHomeInvitationsParams> {
  final HomeInvitationsRepository repository;
  AcceptRejectHomeInvitationsUsecase(this.repository);

  @override
  Future<Either<Failure, ConnectionData>> call(
      AcceptRejectHomeInvitationsParams params) {
    return repository.onAcceptRejectHomeInvitations(params);
  }
}

class AcceptRejectHomeInvitationsParams {
  final int connectionId;
  final int statusId;
  AcceptRejectHomeInvitationsParams(
      {required this.connectionId, required this.statusId});
  Map<String, dynamic> toJson() {
    return {
      'connectionId': connectionId,
      'statusId': statusId,
    };
  }
}
