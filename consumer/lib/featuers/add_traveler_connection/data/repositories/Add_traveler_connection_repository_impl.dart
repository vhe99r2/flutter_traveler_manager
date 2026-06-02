import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/add_traveler_connection/data/models/AddTravelerConnectionResponse.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/repositories/add_traveler_connection_repository.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/use_cases/add_traveler_connection_usecase.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/network/network_info.dart';
import '../data_sources/remote/add_connection_remote_data_source.dart.dart';

typedef _DataSourceChooser = Future<AddTravelerConnectionResponse> Function();
class AddTravelerConnectionRepositoryImpl implements AddTravelerConnectionRepository {

  final AddConnectionRemoteDetailSource remoteDataSource;
  final NetworkInfo networkInfo;

  AddTravelerConnectionRepositoryImpl({required this.remoteDataSource, required this.networkInfo});


  @override
  Future<Either<Failure, AddTravelerConnectionResponse>> addConnection(AddConnectionParams prams)async {
    if (await networkInfo.isConnected) {
      return await _addConnection(() {
        return remoteDataSource.addConnection(prams);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AddTravelerConnectionResponse>> _addConnection(
      _DataSourceChooser getDataSource,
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
