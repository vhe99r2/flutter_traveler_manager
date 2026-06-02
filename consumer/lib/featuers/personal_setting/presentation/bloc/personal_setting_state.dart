import 'package:flutter/material.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceData.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

sealed class PersonalSettingState {}

final class PersonalSettingInitial extends PersonalSettingState {}

class GetPersonalSettingDataState extends PersonalSettingState {
  final NoParams details;
  GetPersonalSettingDataState(this.details);
}

class GetSitePreferenceSuccess extends PersonalSettingState {
  final List<SitePreferenceData> response;
  GetSitePreferenceSuccess(this.response);
  @override
  List<Object> get props => [response];
}

class SettingUpdateSuccessState extends PersonalSettingState {
  final SignupResponse response;
  SettingUpdateSuccessState(this.response);
}

final class SettingThemeChangeState extends PersonalSettingState {
  final ThemeMode themeMode;
  SettingThemeChangeState(this.themeMode);
}

class SettingFailStat extends PersonalSettingState {
  final Failure failure;
  SettingFailStat(this.failure);
  @override
  List<Object> get props => [failure];
}
