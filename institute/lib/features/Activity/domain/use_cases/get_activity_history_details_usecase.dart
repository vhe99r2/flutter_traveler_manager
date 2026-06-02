import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/activityHistory/activity_history_detail_data.dart';
import '../repositories/activity_history_repository.dart';

class GetActivityHistoryDetailsUsecase
    implements
        UseCase<ActivityHistoryDetailData,
            GetActivityHistoryDetailParams> {
  final ActivityHistoryRepository repository;
  GetActivityHistoryDetailsUsecase(this.repository);

  @override
  Future<Either<Failure, ActivityHistoryDetailData>> call(
      GetActivityHistoryDetailParams params) async {
    return await repository.getActivityHistoryDetail(params);
  }
}

class GetActivityHistoryDetailParams extends Equatable {
  final int? collectionId;
  final int? childCollectionId;
  const GetActivityHistoryDetailParams(
      {required this.collectionId, required this.childCollectionId});

  Map<String, dynamic> toJson() =>
      {"collection_id": childCollectionId!=null?childCollectionId==collectionId?collectionId:null:collectionId, "child_collection_id": childCollectionId};

  @override
  List<Object?> get props => [collectionId, childCollectionId];
}
