import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_my_travels/data/models/connection_response.dart';
import 'package:tmo/featuers/home_my_travels/data/models/home_my_travels_response.dart';
import 'package:tmo/featuers/home_my_travels/data/sources/sources.dart';
import 'package:tmo/featuers/home_my_travels/domain/repositories/repositories.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/action_home_my_travels_usercases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';

typedef _HomeMyTravelsDataSourceChooser = Future<HomeMyTravelsData> Function();
typedef _GetHomeMyTravelsDataSourceChooser = Future<GetHomeMyTravelsResponse>
    Function();

class HomeMyTravelsRepositoryImpl implements HomeMyTravelsRepository {
  final HomeMyTravelsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  HomeMyTravelsRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, GetHomeMyTravelsResponse>> onGetHomeMyTravels(
      GetHomeMyTravelsParams params) async {
    if (await networkInfo.isConnected) {
      return await _getHomeMyTravels(() {
        return remoteDataSource.getHomeMyTravels(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, GetHomeMyTravelsResponse>> _getHomeMyTravels(
    _GetHomeMyTravelsDataSourceChooser getDataSource,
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
          "No internet HomeMyTravels. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, HomeMyTravelsData>> onActionHomeMyTravels(
      ActionHomeMyTravelsParams params) async {
    if (await networkInfo.isConnected) {
      return await _actionHomeMyTravels(() {
        return remoteDataSource.actionHomeMyTravels(params);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, HomeMyTravelsData>> _actionHomeMyTravels(
    _HomeMyTravelsDataSourceChooser getDataSource,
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
          "No internet HomeMyTravels. Please check your Wi-Fi or network and try again."));
    }
  }
}
