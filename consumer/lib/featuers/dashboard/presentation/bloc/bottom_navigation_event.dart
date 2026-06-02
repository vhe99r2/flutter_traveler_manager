part of 'bottom_navigation_bloc.dart';

@immutable
sealed class BottomNavigationEvent {

}

class AfterLoginEvent extends BottomNavigationEvent{
  AfterLoginEvent();
}


class CheckUserLoginEvent extends BottomNavigationEvent{
  CheckUserLoginEvent();
}

class DistanceSettingEvent extends BottomNavigationEvent{
  DistanceSettingEvent();
}

class CheckUserLogOutEvent extends BottomNavigationEvent{
  CheckUserLogOutEvent();
}

class OnTabClickEvent extends BottomNavigationEvent{
 final int selectedIndex;
 OnTabClickEvent(this.selectedIndex);
}
class RefreshExploreEvent extends BottomNavigationEvent {}

class ShowAdAfterDoneEvent extends BottomNavigationEvent {}
class UpdateNotificationCountEvent extends BottomNavigationEvent {
  final int count;
  UpdateNotificationCountEvent(this.count);
}

class UpdateNotificationCountFcmEvent extends BottomNavigationEvent {
  final int count;
  UpdateNotificationCountFcmEvent(this.count);
}

class CheckBackgroundServiceRunningEvent extends BottomNavigationEvent {
}
class CheckForRegionalSites extends BottomNavigationEvent {
  final LatLng currentPosition;
  final bool isNotification;
  CheckForRegionalSites(this.currentPosition,this.isNotification);
}


class _OnPositionChanged extends BottomNavigationEvent {
  final Position position;
  _OnPositionChanged(this.position);
}

class StartLocationTracking extends BottomNavigationEvent {
}

class StopLocationTracking extends BottomNavigationEvent {

}

class StartGeolocationRequested extends BottomNavigationEvent {

}

class StopGeolocationRequested extends BottomNavigationEvent {}

class _PositionArrived extends BottomNavigationEvent {
  final Position pos;
   _PositionArrived(this.pos);
  @override
  List<Object?> get props => [pos.latitude, pos.longitude, pos.timestamp];
}