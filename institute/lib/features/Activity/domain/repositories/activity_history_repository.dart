import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/Activity/domain/use_cases/get_activity_history_details_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import '../../data/models/ActivityResponse.dart';
import '../../data/models/activityHistory/activity_history_detail_data.dart';
import '../use_cases/get_activity_usecase.dart';

abstract class ActivityHistoryRepository {
  Future<Either<Failure, ActivityResponse>> getActivityHistory(
      ActivityListParams parms);

  Future<Either<Failure, ActivityHistoryDetailData>>
  getActivityHistoryDetail(GetActivityHistoryDetailParams params);
}
