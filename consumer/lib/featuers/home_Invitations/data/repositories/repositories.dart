import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/data/models/connection_response.dart';
import 'package:tmo/featuers/home_Invitations/data/sources/sources.dart';
import 'package:tmo/featuers/home_Invitations/domain/repositories/repositories.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';

typedef _ConnectionDataSourceChooser = Future<ConnectionData> Function();
typedef _AddHomeInvitationsDataSourceChooser
    = Future<GetHomeInvitationsResponse> Function();

class HomeInvitationsRepositoryImpl implements HomeInvitationsRepository {
  final HomeInvitationsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  HomeInvitationsRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, GetHomeInvitationsResponse>> onGetHomeInvitations(
      GetHomeInvitationsParams params) async {
    if (await networkInfo.isConnected) {
      return await _getHomeInvitations(() {
        return remoteDataSource.getHomeInvitations(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, GetHomeInvitationsResponse>> _getHomeInvitations(
    _AddHomeInvitationsDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, ConnectionData>> onAcceptRejectHomeInvitations(
      AcceptRejectHomeInvitationsParams params) async {
    if (await networkInfo.isConnected) {
      return await _acceptRejectHomeInvitations(() {
        return remoteDataSource.acceptRejectHomeInvitations(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ConnectionData>> _acceptRejectHomeInvitations(
    _ConnectionDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }
}
