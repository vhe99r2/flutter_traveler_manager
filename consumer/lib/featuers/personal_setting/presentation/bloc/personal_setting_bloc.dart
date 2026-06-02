import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_event.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_state.dart';
import '../../../../core/error/failures.dart';
import '../../domian/use_case/personal_setting_update_usecase.dart';


class PersonalSettingBloc
    extends Bloc<PersonalSettingEvent, PersonalSettingState> {
  final PersonalSettingUpdateUsecase _getSitePreferenceUseCase;

  String email = "";
  String userName = "";
  final SharedPreferences _prefs;
  static const String _themeKey = 'app_theme';
   ThemeMode themeMode = ThemeMode.system;

  PersonalSettingBloc(this._getSitePreferenceUseCase, this._prefs)
      : super(PersonalSettingInitial()) {
    // on<GetSitePreferenceEvent>(_onGetPreference);
    on<UpdateSettingDetailEvent>(_updatePersonalData);
    on<SettingChangeTheme>(_onChangeTheme);
    on<PersonalSettingLoadTheme>(_onLoadTheme);
  }

  void _onLoadTheme(
      PersonalSettingLoadTheme event, Emitter<PersonalSettingState> emit) {
    final savedTheme = _prefs.getString(_themeKey);
    if (savedTheme != null) {
      emit(SettingThemeChangeState(
          ThemeMode.values.firstWhere((e) => e.toString() == savedTheme)));
    }
  }

  void _onChangeTheme(
      SettingChangeTheme event, Emitter<PersonalSettingState> emit) async {
    await _prefs.setString(_themeKey, event.themeMode.toString());
    themeMode = event.themeMode;
    emit(SettingThemeChangeState(event.themeMode));
  }

  void _updatePersonalData(UpdateSettingDetailEvent event,
      Emitter<PersonalSettingState> emit) async {
    try {
      print("Call upadte");
      final result = await _getSitePreferenceUseCase(event.param);
      result.fold(
        (failure) => emit(SettingFailStat(failure)),
        (user) {
          emit(SettingUpdateSuccessState(user));
        },
      );
    } catch (e) {
      emit(SettingFailStat(CacheFailure()));
    }
  }
}
