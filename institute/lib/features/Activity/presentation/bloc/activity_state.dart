part of 'activity_bloc.dart';

@immutable
sealed class ActivityState {}

final class ActivityInitial extends ActivityState {}

final class ActivityHistoryLoading
    extends ActivityState {
}

final class ActivityHistorySuccess
    extends ActivityState {
  final List<ActivityDataItems> response;
  ActivityHistorySuccess(this.response);
}



final class ActivityHistoryDetailSuccess
    extends ActivityState {
  final ActivityHistoryDetailData response;
  ActivityHistoryDetailSuccess(this.response);
}

final class ActivityHistoryFail extends ActivityState {
  final Failure failure;
  ActivityHistoryFail(this.failure);
  @override
  List<Object> get props => [failure];
}
