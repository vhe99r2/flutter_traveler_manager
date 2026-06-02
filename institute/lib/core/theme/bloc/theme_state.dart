part of 'theme_bloc.dart';

@immutable
sealed class ThemeState {}

final class ThemeInitial extends ThemeState {}

final class ThemeChageState extends ThemeState{
  final ThemeMode themeMode;
  ThemeChageState(this.themeMode);
}