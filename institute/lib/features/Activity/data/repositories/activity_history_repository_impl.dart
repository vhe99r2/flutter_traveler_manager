import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/Activity/data/data_sources/remote/activity_history_remote_data_source.dart';
import 'package:tmo_institution/features/Activity/domain/repositories/activity_history_repository.dart';
import 'package:tmo_institution/features/Activity/domain/use_cases/get_activity_history_details_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/use_cases/get_activity_usecase.dart';
import '../models/ActivityResponse.dart';
import '../models/activityHistory/activity_history_detail_data.dart';

typedef _DataSourceChooser = Future<ActivityResponse> Function();
typedef _ActivityHistoryDetailDataSourceChooser
    = Future<ActivityHistoryDetailData> Function();

class ActivityHistoryRepositoryImpl implements ActivityHistoryRepository {
  final ActivityHistoryRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ActivityHistoryRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, ActivityResponse>> _authenticate(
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

  @override
  Future<Either<Failure, ActivityResponse>> getActivityHistory(
      ActivityListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getActivityHistoryList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, ActivityHistoryDetailData>> _getActivityHistoryDetail(
      _ActivityHistoryDetailDataSourceChooser getDataSource,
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





  @override
  Future<Either<Failure, ActivityHistoryDetailData>> getActivityHistoryDetail(GetActivityHistoryDetailParams params)async{
    if (await networkInfo.isConnected) {
      return await _getActivityHistoryDetail(() {
        return remoteDataSource.getActivityHistoryDetailList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
