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


final class ChangeLanguageSuccessState extends BottomNavigationState {

}
final class AfterLogOutState extends BottomNavigationState {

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

