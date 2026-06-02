import 'package:flutter/material.dart';

import '../../domian/use_case/personal_setting_update_usecase.dart';



@immutable
sealed class PersonalSettingEvent {}

class GetOrganizationDataEvent extends PersonalSettingEvent {}

class GetSitePreferenceEvent extends PersonalSettingEvent {}

class UpdateSettingDetailEvent extends PersonalSettingEvent {
  final PersonalSettingParams param;
  UpdateSettingDetailEvent(this.param);
}

class SettingChangeTheme extends PersonalSettingEvent {
  final ThemeMode themeMode;
  SettingChangeTheme(this.themeMode);
}

class PersonalSettingLoadTheme extends PersonalSettingEvent {
  PersonalSettingLoadTheme();
}
