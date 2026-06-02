import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeChageState> {
  final SharedPreferences _prefs;
  static const String _themeKey = 'app_theme';
   ThemeMode themeMode = ThemeMode.system;

  ThemeBloc(this._prefs) : super(ThemeChageState(ThemeMode.system)) {
    on<LoadTheme>(_onLoadTheme);
    on<ChangeTheme>(_onChangeTheme);
  }

  void _onLoadTheme(LoadTheme event, Emitter<ThemeState> emit) {
    try {
      final savedTheme = _prefs.getString(_themeKey);
      if (savedTheme != null) {
        final mode = ThemeMode.values.firstWhere(
          (e) => e.toString() == savedTheme,
          orElse: () => ThemeMode.system,
        );
        emit(ThemeChageState(mode));
      }
    } catch (e) {
      print("Error loading theme: $e");
      emit(ThemeChageState(ThemeMode.system));
    }
  }

  void _onChangeTheme(ChangeTheme event, Emitter<ThemeState> emit) async {
    await _prefs.setString(_themeKey, event.themeMode.toString());
    themeMode = event.themeMode;
    emit(ThemeChageState(event.themeMode));
  }
}