import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/Activity/data/models/activityHistory/activity_history_detail_response.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import '../../../domain/use_cases/get_activity_history_details_usecase.dart';
import '../../../domain/use_cases/get_activity_usecase.dart';
import '../../models/ActivityResponse.dart';
import '../../models/activityHistory/activity_history_detail_data.dart';

abstract class ActivityHistoryRemoteDataSource {
  Future<ActivityResponse> getActivityHistoryList(ActivityListParams params);
  Future<ActivityHistoryDetailData> getActivityHistoryDetailList(GetActivityHistoryDetailParams params);

}

class ActivityHistoryRemoteDataSourceImpl
    implements ActivityHistoryRemoteDataSource {
  final Dio client;
  ActivityHistoryRemoteDataSourceImpl({required this.client});

  @override
  Future<ActivityResponse> getActivityHistoryList(
      ActivityListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getActivity,
          queryParameters: params.toJson());
      final authData = ActivityResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<ActivityHistoryDetailData> getActivityHistoryDetailList(GetActivityHistoryDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.getActivityHistoryDetail,
          data: params.toJson());
      final authData = ActivityHistoryDetailResponse.fromJson(response.data);
      return authData.data!;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
  }
}
}
