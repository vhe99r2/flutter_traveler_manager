import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/Activity/domain/repositories/activity_history_repository.dart';
import '../../data/models/ActivityResponse.dart';

class GetActivityUseCase
    implements UseCase<ActivityResponse, ActivityListParams> {
  final ActivityHistoryRepository repository;

  GetActivityUseCase(this.repository);

  @override
  Future<Either<Failure, ActivityResponse>> call(params) async {
    return await repository.getActivityHistory(params);
  }
}

class ActivityListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  final String startDate;
  final String endData;
  const ActivityListParams(
      {required this.page, required this.pageSize, required this.search,required this.startDate, required this.endData});


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = pageSize;

    if (search.isNotEmpty) {
      map['search'] = search;
    }
    if (startDate.isNotEmpty) {
      map['startDate'] = startDate;
    }
    if (endData.isNotEmpty) {
      map['endDate'] = endData;
    }

    return map;
  }

  @override
  List<Object?> get props => [page, pageSize, search];
}
