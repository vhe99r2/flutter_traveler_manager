part of 'bottom_navigation_bloc.dart';

@immutable
sealed class BottomNavigationState {}

final class BottomNavigationInitial extends BottomNavigationState {

}

final class BottomNavigationSignIn extends BottomNavigationState {

}

final class UserLoginSuccessState extends BottomNavigationState {
  final String token;
  UserLoginSuccessState(this.token);
}
final class AfterLoginState extends BottomNavigationState {

}

final class AfterLogOutState extends BottomNavigationState {


}

final class UpdateNotificationCountState extends BottomNavigationState {
  final int count;
  UpdateNotificationCountState(this.count);
}

final class UpdateNotificationCountFcmState extends BottomNavigationState {
  final int count;
  UpdateNotificationCountFcmState(this.count);
}


final class DistanceSettingState extends BottomNavigationState {

}
final class OnTabClick extends BottomNavigationState{
  final int selected;
  OnTabClick(this.selected);
}

class DashboardUserLoggedFail extends BottomNavigationState {
  final Failure failure;
  DashboardUserLoggedFail(this.failure);
  @override
  List<Object> get props => [failure];
}
class RefreshExploreState extends BottomNavigationState {}

class ShowAdAfterDoneState extends BottomNavigationState {}


class RegionalSitesFound extends BottomNavigationState {
  final List<TmoSiteNearByItems> sites;
  final bool isNotification;
  RegionalSitesFound(this.sites,this.isNotification);
}

class RegionalSitesCheckInProgress extends BottomNavigationState {

}

class RegionalSitesCheckFailed extends BottomNavigationState {
  final String message;
  RegionalSitesCheckFailed(this.message);
}

class GetChangeLocationState extends BottomNavigationState {
  final Position changePosition;
  GetChangeLocationState(this.changePosition);
  @override
  List<Object> get props => [changePosition];
}

class StartGeolocationRequestedState extends BottomNavigationState {

}

