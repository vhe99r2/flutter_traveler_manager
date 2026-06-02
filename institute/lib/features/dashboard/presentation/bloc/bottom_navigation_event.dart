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

class CheckUserLogOutEvent extends BottomNavigationEvent{
  CheckUserLogOutEvent();
}

class ChangeLanguageEvent extends BottomNavigationEvent{
  ChangeLanguageEvent();
}




class OnTabClickEvent extends BottomNavigationEvent{
 final int selectedIndex;
 OnTabClickEvent(this.selectedIndex);
}


class ChangeLocale extends BottomNavigationEvent {
  final Locale locale;
  ChangeLocale(this.locale);
}
