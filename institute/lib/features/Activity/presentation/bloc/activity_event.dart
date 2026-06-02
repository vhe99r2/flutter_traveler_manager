part of 'activity_bloc.dart';

@immutable
sealed class ActivityEvent {
}


class ActivityHistoryGetDataEvent
    extends ActivityEvent {
  ActivityHistoryGetDataEvent();
}

class ActivityHistoryDetailGetDataEvent
    extends ActivityEvent {
  ActivityHistoryDetailGetDataEvent();
}

class ActivityListGetDataEvent extends ActivityEvent {
   ActivityListGetDataEvent();
}
