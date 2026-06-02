import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/Activity/data/models/ActivityDataItems.dart';
import 'package:tmo_institution/features/Activity/domain/use_cases/get_activity_history_details_usecase.dart';
import 'package:tmo_institution/features/Activity/domain/use_cases/get_activity_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../collection/collection_movement_history/data/models/CollectionMovementHistoryDataItems.dart';
import '../../data/models/activityHistory/activity_history_detail_data.dart';

part 'activity_event.dart';
part 'activity_state.dart';

class ActivityBloc extends Bloc<ActivityEvent, ActivityState> {
  int pageSize = 20;
  String search = "";
  String startDate = "";
  String endData = "";
  int totalPage = 1;
  int currentPage = 1;
  int? collectionId;
  int? childCollectionId;
  String? mainImage = "";
  final GetActivityUseCase _activityUseCase;
  final GetActivityHistoryDetailsUsecase _activityHistoryDetailsUsecase;
  ActivityBloc(this._activityUseCase,this._activityHistoryDetailsUsecase) : super(ActivityInitial()) {
    on<ActivityEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<ActivityHistoryGetDataEvent>(_onGetActivityHistoryList);
    on<ActivityHistoryDetailGetDataEvent>((event, emit) async {
      try {
        emit(ActivityHistoryLoading());
        print("collection id-----${collectionId}  ${childCollectionId}");
        final result = await _activityHistoryDetailsUsecase(
            GetActivityHistoryDetailParams(
                collectionId: collectionId,
                childCollectionId: childCollectionId));
        result.fold(
              (failure) => emit(ActivityHistoryFail(failure)),
              (user) {
            emit(ActivityHistoryDetailSuccess(user));
          },
        );
      } catch (e) {
        emit(ActivityHistoryFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<ActivityListGetDataEvent>((event, emit) async{
      try {
        emit(ActivityHistoryLoading());
        final result = await _activityUseCase(ActivityListParams(
            page: currentPage, pageSize: pageSize, search: search,startDate: startDate, endData: endData));
        result.fold(
              (failure) => emit(ActivityHistoryFail(failure)),
              (user) {
            emit(ActivityHistorySuccess(user.data!.items!));
            totalPage = user.data!.meta?.totalPages ?? 0;
            currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(ActivityHistoryFail(ExceptionFailure(unKnowErrorMessage)));
      }

    });
  }

  void _onGetActivityHistoryList(
      ActivityHistoryGetDataEvent event, Emitter<ActivityState> emit) async {
    try {
      emit(ActivityHistoryLoading());
      final result = await _activityUseCase(ActivityListParams(
          page: currentPage, pageSize: pageSize, search: search,startDate: "", endData: ""));
      result.fold(
        (failure) => emit(ActivityHistoryFail(failure)),
        (user) {
          emit(ActivityHistorySuccess(user.data!.items!));
          totalPage = user.data!.meta?.totalPages ?? 0;
          currentPage = user.data!.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(ActivityHistoryFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
