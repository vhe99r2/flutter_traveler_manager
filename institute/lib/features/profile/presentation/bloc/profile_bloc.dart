import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/features/profile/data/models/ProfileData.dart';
import 'package:tmo_institution/features/profile/data/models/member/TeamMemberItems.dart';
import 'package:tmo_institution/features/profile/domian/use_case/get_team_member_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/institute_profile_update_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../signup/data/models/collectionSize/CollectionSizeData.dart';
import '../../../signup/data/models/companySize/CompanySizeData.dart';
import '../../../signup/data/models/primaryUseOfApp/primary_use_of_app_response.dart';
import '../../../signup/data/models/yourRole/your_role_data.dart';
import '../../../signup/domain/use_cases/get_organization_collection_size_usecase.dart';
import '../../../signup/domain/use_cases/get_organization_size_usecase.dart';
import '../../../signup/domain/use_cases/get_primary_use_of_app_usecase.dart';
import '../../../signup/domain/use_cases/get_your_role_usecase.dart';
import '../../domian/use_case/change_password_usecase.dart';
import '../../domian/use_case/delete_account_usecase.dart';
import '../../domian/use_case/get_curator_profile_detail_usecase.dart';
import '../../domian/use_case/get_your_role_usecase.dart';
import '../../domian/use_case/personal_setting_update_usecase.dart';
import '../../domian/use_case/signout_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ChangePasswordUsecase changePasswordUsecase;
  final InstituteProfileUpdateUsecase _profileUpdateUsecasee;
  final GetCuratorProfileDetailUsecase _curatorProfileDetailUsecase;
  final GetPrimaryUseOfAppUsecase _primaryUseOfAppUsecase;
  final GetTeamMemberUsecase _getTeamMemberUsecase;
  final GetOrganizationSizeUsecase _organizationSizeUsecase;
  final GetOrganizationCollectionSizeUsecase _organizationCollectionSizeUsecase;
  final GetYourAdminRoleUsecase _yourRoleUsecase;
  final PersonalSettingUpdateUsecase _personalSettingUpdateUsecase;
  final SignoutUsecase _signoutUsecase;
  final DeleteAccountUsecase _accountUsecase;
  String email = "";
  String companyName = "";
  final SharedPreferences _prefs;
  static const String _themeKey = 'app_theme';
  static ThemeMode themeMode = ThemeMode.system;
  bool isPrivacyPolicy = false;
  int pageSize = 20;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  ProfileBloc(
      this.changePasswordUsecase,
      this._profileUpdateUsecasee,
      this._curatorProfileDetailUsecase,
      this._yourRoleUsecase,
      this._organizationSizeUsecase,
      this._primaryUseOfAppUsecase,
      this._organizationCollectionSizeUsecase,
      this._prefs,
      this._getTeamMemberUsecase,
      this._personalSettingUpdateUsecase,
      this._signoutUsecase,
      this._accountUsecase,
      )
      : super(ProfileInitial()) {
    on<ChangePasswordEvent>(_onChangePassword);
    on<GetOrganizationDataEvent>(_onLocalDataGet);
    on<GetPrimaryUseOfApp>(_onGetPrimaryUseOfApp);
    on<GetOrganizationSize>(_onGetOrganizationSize);
    on<GetOrganizationCollectionSize>(_onGetOrganizationCollectionSize);
    on<GetYourRole>(_onGetYourRole);
    on<UpdateCuratorProfile>(_onUpdateProfileData);
    on<ProfileLoadTheme>(_onLoadTheme);
    on<ProfileChangeTheme>(_onChangeTheme);
    on<GetTeamMemberEvent>(_onGetTeamMemberList);
    on<UpdateSettingDetailEvent>(_updatePersonalData);
    on<SignoutEvent>(_signOut );
    on<DeleteAccountEvent>(_deleteAccount);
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
  void _updatePersonalData(UpdateSettingDetailEvent event,
      Emitter<ProfileState> emit) async {
    try {
      print("Call upadte");
      final result = await _personalSettingUpdateUsecase(event.param);
      result.fold(
            (failure) => emit(ChangePasswordFailureState(failure)),
            (user) {
          emit(SettingUpdateSuccessState(user));
        },
      );
    } catch (e) {
      emit(ChangePasswordFailureState(CacheFailure()));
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


  void _onLoadTheme(ProfileLoadTheme event, Emitter<ProfileState> emit) {
    final savedTheme = _prefs.getString(_themeKey);
    if (savedTheme != null) {
      emit(ProfileThemeChangeState(
          ThemeMode.values.firstWhere((e) => e.toString() == savedTheme)));
    }
  }

  void _onChangeTheme(
      ProfileChangeTheme event, Emitter<ProfileState> emit) async {
    await _prefs.setString(_themeKey, event.themeMode.toString());
    themeMode = event.themeMode;
    emit(ProfileThemeChangeState(event.themeMode));
  }

  Future<FutureOr<void>> _onChangePassword(
      ChangePasswordEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());

      final result = await changePasswordUsecase(
          ChangePasswordParams(event.newPassword, event.oldPassword));
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(ChangePasswordSuccessState()),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onLocalDataGet(
      GetOrganizationDataEvent event, Emitter<ProfileState> emit) async {
    try {
      final result = await _curatorProfileDetailUsecase(NoParams());
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) {
          email = user.data!.organisationDetail!.email!;
          companyName == user.data!.organisationDetail!.companyName!;
          emit(GetProfileDataState(user.data!));
        },
      );
    } catch (e) {
      emit(ChangePasswordFailureState(CacheFailure()));
    }
  }

  void _onGetPrimaryUseOfApp(
      GetPrimaryUseOfApp event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());
      final result = await _primaryUseOfAppUsecase(NoParams());
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(GetPrimaryUseOfAppSuccess(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetTeamMemberList(
      GetTeamMemberEvent event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());
      final result = await _getTeamMemberUsecase(TeamMemberListParams(
          page: currentPage,
          pageSize: pageSize,
          search: search,
          startDate: "",
          endData: ""));
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(GetTeamMemberListSuccess(user.data!.items!)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetOrganizationSize(
      GetOrganizationSize event, Emitter<ProfileState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _organizationSizeUsecase(NoParams());
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(GetOrganizationSizeSuccess(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetOrganizationCollectionSize(
      GetOrganizationCollectionSize event, Emitter<ProfileState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _organizationCollectionSizeUsecase(NoParams());
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(GetOrganizationCollectionSizeSuccess(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onGetYourRole(GetYourRole event, Emitter<ProfileState> emit) async {
    try {
      // emit(SignupLoading());
      final result = await _yourRoleUsecase(NoParams());
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(GetYourRoleSuccess(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onUpdateProfileData(
      UpdateCuratorProfile event, Emitter<ProfileState> emit) async {
    try {
      emit(ChangePasswordProgress());
      print(event.params.toJson().toString());
      final result = await _profileUpdateUsecasee(event.params);
      result.fold(
        (failure) => emit(ChangePasswordFailureState(failure)),
        (user) => emit(UpdateCuratorProfileDetailSuccess(user)),
      );
    } catch (e) {
      emit(ChangePasswordFailureState(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
