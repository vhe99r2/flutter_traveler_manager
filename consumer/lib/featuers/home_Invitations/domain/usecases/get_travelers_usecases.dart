import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/domain/repositories/repositories.dart';

class GetHomeInvitationsUsecase
    implements UseCase<GetHomeInvitationsResponse, GetHomeInvitationsParams> {
  final HomeInvitationsRepository repository;
  GetHomeInvitationsUsecase(this.repository);

  @override
  Future<Either<Failure, GetHomeInvitationsResponse>> call(
      GetHomeInvitationsParams params) {
    return repository.onGetHomeInvitations(params);
  }
}

class GetHomeInvitationsParams {
  final String connectionStatus;
  final int requestStatus;
  final int page;
  final int limit;
  GetHomeInvitationsParams(
      {required this.connectionStatus,
      required this.requestStatus,
      required this.page,
      required this.limit});
  toJson() {
    return {
      "connectionStatus": connectionStatus,
      "requestStatus": requestStatus,
      "page": page,
      "limit": limit,
    };
  }
}
