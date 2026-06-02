import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo/featuers/profile/data/models/Profile_summary_response.dart';
import 'package:tmo/featuers/profile/data/models/profile_summary_data.dart';
import 'package:tmo/featuers/profile/domian/use_case/consumer_profile_update_usecase.dart';
import 'package:tmo/featuers/profile/domian/use_case/delete_account_usecase.dart';
import 'package:tmo/featuers/profile/domian/use_case/signout_usecase.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/signup/presentation/bloc/signup_bloc.dart';
import 'package:tmo/featuers/verifyOtp/data/models/ConsumerVerifyData.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../me_profile/data/models/ProfileData.dart';
import '../../../me_profile/domain/use_cases/get_cached_oragnization_detail_usecase.dart';
import '../../../me_profile/domain/use_cases/get_profile_data_usecase.dart';
import '../../../signup/data/models/Language/lang_model.dart';
import '../../../signup/data/models/sitePreference/SitePreferenceData.dart';
import '../../../signup/domain/use_cases/get_site_preference_use_case.dart';
import '../../../signup/domain/use_cases/language_usecase.dart';
import '../../domian/use_case/change_password_usecase.dart';
import '../../domian/use_case/delete_profile_summary_usecase.dart';
import '../../domian/use_case/get_profile_summary_usecase.dart';
import '../../domian/use_case/update_profile_summary_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {

  ChangePasswordUsecase changePasswordUsecase;
  final GetProfileDataUsecase  _localOrganizationDataUseCase;
  final GetLanguages _getLanguages;
  final GetSitePreferenceUseCase _getSitePreferenceUseCase;
  final ConsumerProfileUpdateUsecase _consumerProfileUpdateUsecase;
  final SignoutUsecase _signoutUsecase;
  final DeleteAccountUsecase _accountUsecase;
  final GetProfileSummaryUsecase _getProfileSummaryUsecase;
  final UpdateProfileSummaryUsecase _updateProfileSummaryUsecase;
  final DeleteProfileSummaryUsecase _deleteProfileSummaryUsecase;
  String email = "";
  String userName = "";
  ProfileData? details = null;
  final SharedPreferences _prefs;
  static const String _themeKey = 'app_theme';
  static ThemeMode themeMode = ThemeMode.system;

  ProfileBloc(this.changePasswordUsecase,this._localOrganizationDataUseCase,this._getSitePreferenceUseCase,
      this._consumerProfileUpdateUsecase,this._prefs,
      this._getLanguages,this._signoutUsecase,this._accountUsecase,
      this._getProfileSummaryUsecase,this._updateProfileSummaryUsecase,this._deleteProfileSummaryUsecase
      ) : super(ProfileInitial()) {
    on<ChangePasswordEvent>(_onChangePassword);
    on<GetOrganizationDataEvent>(_onLocalDataGet);
    on<GetSitePreferenceEvent>(_onGetPreference);
    on<UpdateProfileDetailEvent>(_updateProfileData);
    on<GetLanguagesEvent>(_onGetLanguages);
    on<SignoutEvent>(_signOut );
    on<DeleteAccountEvent>(_deleteAccount);
    on<GetProfileSummaryEvent>(_getProfileSummary);
    on<UpdateProfileSummaryEvent>(_updateProfileSummary);
    on<DeleteProfileSummaryEvent>(_deleteProfileSummary);



  }

  void _onLoadTheme(ProfileLoadTheme event, Emitter<ProfileState> emit) {
    final savedTheme = _prefs.getString(_themeKey);
    if (savedTheme != null) {
      emit(ProfileThemeChangeState(ThemeMode.values.firstWhere((e) => e.toString() == savedTheme)));
    }
  }

  void _onChangeTheme(ProfileChangeTheme event, Emitter<ProfileState> emit) async {
    await _prefs.setString(_themeKey, event.themeMode.toString());
    themeMode = event.themeMode;
    emit(ProfileThemeChangeState(event.themeMode));
  }



  void _onChangePassword(ChangePasswordEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());

      final result = await changePasswordUsecase(ChangePasswordParams(event.newPassword, event.oldPassword));
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) => emit(ChangePasswordSuccessState()),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _deleteProfileSummary(DeleteProfileSummaryEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());

      final result = await _deleteProfileSummaryUsecase(NoParams());
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) => emit(DeleteProfileSummarySuccessState()),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _getProfileSummary(GetProfileSummaryEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());

      final result = await _getProfileSummaryUsecase(NoParams());
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) => emit(GetProfileSummarySuccessState(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  Future<FutureOr<void>> _updateProfileSummary(UpdateProfileSummaryEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());

      final result = await _updateProfileSummaryUsecase(event.prams);
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
             (user) => emit(UpdateProfileSummarySuccessState(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }



  void _onLocalDataGet(GetOrganizationDataEvent event, Emitter<ProfileState> emit)async{
    try {
      emit(ChangePasswordProgress());
     final result = await _localOrganizationDataUseCase(NoParams());
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user){
              details=user.data;
              email=details?.userInfo?.email??"";
              userName=details?.userInfo?.username??"";
              emit(GetProfileDataState(user.data!));
              },
      );
    } catch (e) {
      emit(ChangePasswordFailureState(CacheFailure()));
    }


  }

  void _onGetPreference(GetSitePreferenceEvent event, Emitter<ProfileState> emit) async {
    try {
    //  emit(ChangePasswordProgress());
      final result = await _getSitePreferenceUseCase(NoParams());
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) => emit(GetSitePreferenceSuccess(user.data!)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
  FutureOr<void> _updateProfileData(UpdateProfileDetailEvent event, Emitter<ProfileState> emit) async {
    print("Processing UpdateProfileDetailEvent...");
    try {
      emit(ChangePasswordProgress());
      final result = await _consumerProfileUpdateUsecase(event.param);
      result.fold(
            (failure) {
          print("UpdateProfileDetailEvent failed: $failure");
          emit(ChangePasswordFailureState(failure));
        },
            (user) {
          print("UpdateProfileDetailEvent success: $user");
          emit(ProfileUpdateSuccessState(user));
        },
      );
    } catch (e) {
      print("UpdateProfileDetailEvent error: $e");
      emit(ChangePasswordFailureState(ExceptionFailure("Failed to update profile: $e")));
    }
  }

  Future<void> _signOut(SignoutEvent event, Emitter<ProfileState> emit) async {
    try {
        emit(ChangePasswordProgress());
      final result = await _signoutUsecase(NoParams());
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) => emit(SignoutSuccessState()),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }


  }

  Future<void> _deleteAccount(DeleteAccountEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());
      final result = await _accountUsecase(NoParams());
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) => emit(SignoutSuccessState()),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  FutureOr<void> _onGetLanguages(GetLanguagesEvent event, Emitter<ProfileState> emit) async {
    print("Processing GetLanguagesEvent...");
    try {
      emit(ProfileLoadingState());
      final result = await _getLanguages(NoParams());
      result.fold(
            (failure) {
          print("GetLanguagesEvent failed: $failure");
          emit(ChangePasswordFailureState(failure));
        },
            (languages) {
          print("GetLanguagesEvent success: $languages");
          emit(GetLanguagesSuccess(languages));
        },
      );
    } catch (e) {
      print("GetLanguagesEvent error: $e");
      emit(ChangePasswordFailureState(ExceptionFailure("Failed to load languages: $e")));
    }
  }
}
