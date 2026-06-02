import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/connected_user/ConnectedTravelerResponse.dart';
import 'package:tmo/featuers/travelers_item/data/models/user_connection_response.dart';
import 'package:tmo/featuers/travelers_item/data/sources/sources.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/get_connected_travelers_usecases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/remove_connection_attachment_usercases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/update_travelers_usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';

typedef _UserConnectionDataSourceChooser = Future<UserConnectionData>
    Function();
typedef _GetConnectedDataSourceChooser = Future<ConnectedTravelerResponse>
    Function();
typedef _AddTravelersItemDataSourceChooser = Future<AddTravelersItemResponse>
    Function();

class TravelersItemRepositoryImpl implements TravelersItemRepository {
  final TravelersItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  TravelersItemRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, AddTravelersItemResponse>> onUpdateTravelersItem(
      AddTravelersItemParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateTravelersItem(() {
        return remoteDataSource.updateTravelersItem(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AddTravelersItemResponse>> _updateTravelersItem(
    _AddTravelersItemDataSourceChooser getDataSource,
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
  Future<Either<Failure, UserConnectionData>> onRemoveConnectionTravelersItem(
      RemoveConnectionTravelersItemParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _deleteTravelersItem(() {
        return remoteDataSource.removeConnectionTravelersItem(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UserConnectionData>> _deleteTravelersItem(
    _UserConnectionDataSourceChooser getDataSource,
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
  Future<Either<Failure, ConnectedTravelerResponse>> getConnectedTraveler(
      GetConnectionParam prams) async {
    if (await networkInfo.isConnected) {
      return await _connectedTravelers(() {
        return remoteDataSource.getConnectedUser(prams);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ConnectedTravelerResponse>> _connectedTravelers(
    _GetConnectedDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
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
