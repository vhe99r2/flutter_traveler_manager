import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/features/organization_settings/data/models/CreateUserEmailBodyResponse.dart';
import 'package:tmo_institution/features/organization_settings/data/models/uploadHomeImageLogo/UploadHomeImageLogoResponse.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/delete_organization_description_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/delete_user_email_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/get_org_description_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/institute_home_banner_logo_delete_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/institute_home_banner_logo_upload_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/update_city_country_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../profile/data/models/ProfileData.dart';
import '../../../profile/domian/use_case/get_curator_profile_detail_usecase.dart';
import '../../data/models/CreateUserEmailBodyData.dart';
import '../../data/models/orgDescription/CreateOrgDescriptionData.dart';
import '../../data/models/orgDescription/CreateOrganizationDescriptionResponse.dart';
import '../../domain/use_cases/create_organization_description_usecase.dart';
import '../../domain/use_cases/create_user_email_usecase.dart';
import '../../domain/use_cases/get_user_email_usecase.dart';

part 'organization_setting_event.dart';
part 'organization_setting_state.dart';


class OrganizationSettingsBloc
    extends Bloc<OrganizationSettingsEvent, OrganizationSettingsState> {
  File? bannerImage;
  final CreateUserEmailUseCase _createUserEmailUseCase;
  final GetUserEmailUseCase _getUserEmailUseCase; // Add this
  final InstituteHomeBannerLogoUploadUsecase _instituteHomeBannerLogoUploadUsecase;
  final GetCuratorProfileDetailUsecase _curatorProfileDetailUsecase;
  final InstituteHomeBannerLogoDeleteUsecase _instituteHomeBannerLogoDeleteUsecase;
  final DeleteUserEmailUseCase _deleteUserEmailUseCase;
  final CreateOrganizationDescriptionUsecase _createOrganizationDescriptionUsecase;
  final DeleteOrganizationDescriptionUsecase _deleteOrganizationDescriptionUsecase;
  final GetOrgDescriptionUsecase _getOrgDescriptionUsecase;
  final UpdateCityCountryUsecase _cityCountryUsecase;

  OrganizationSettingsBloc(this._createUserEmailUseCase,this._instituteHomeBannerLogoUploadUsecase,
      this._curatorProfileDetailUsecase, this._getUserEmailUseCase,this._instituteHomeBannerLogoDeleteUsecase,this._deleteUserEmailUseCase,
      this._createOrganizationDescriptionUsecase,this._getOrgDescriptionUsecase,this._deleteOrganizationDescriptionUsecase,this._cityCountryUsecase)
      : super(OrganizationSettingInitial()) {
    on<OrganizationSettingsEvent>((event, emit) {});
    on<GetEmailBodyDataEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _getUserEmailUseCase(NoParams());
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(GetEmailBodyDataState(emailBodyResponse.data)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<GetOrganizationDescriptionDataEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _getOrgDescriptionUsecase(NoParams());
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(GetOrganizationDescriptionDataState(emailBodyResponse.data)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<UpdateCityCountryDataEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _cityCountryUsecase(event.params);
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(UpdateCityCountryDataSuccessState(emailBodyResponse)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<DeleteHomeImageEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _instituteHomeBannerLogoDeleteUsecase("home_screen_image");
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(DeleteHomeImageDataState(emailBodyResponse)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<DeleteLogoImageEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _instituteHomeBannerLogoDeleteUsecase("logo_image");
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(DeleteLogoImageDataState(emailBodyResponse)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<DeleteEmailBodyDataEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _deleteUserEmailUseCase(NoParams());
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(DeleteEmailBodyDataState(emailBodyResponse)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<DeleteOrgnaizationDescriptionDataEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _deleteOrganizationDescriptionUsecase(NoParams());
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (emailBodyResponse) => emit(DeleteOrganizationDescriptionDataState(emailBodyResponse)),
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<GetOrganizationDataEvent>((event, emit) async{
      try{
        emit(OrganizationSettingLoading());
        final result = await _curatorProfileDetailUsecase(NoParams());
          result.fold(
                (failure) => emit(OrganizationSettingFail(failure)),
                (user) => emit(GetProfileDataState(user.data!)),
          );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateNewUserEmailBodyEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _createUserEmailUseCase(event.params);
        result.fold(
          (failure) => emit(OrganizationSettingFail(failure)),
          (role) {
            emit(CreateNewUserEmailBodySuccess(role));
          },
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateNewOrganizationDescriptionEvent>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _createOrganizationDescriptionUsecase(event.params);
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (role) {
            emit(CreateOrganizationDescriptionSuccess(role));
          },
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<UploadHomeBannerLogoImage>((event, emit) async {
      try {
        emit(OrganizationSettingLoading());
        final result = await _instituteHomeBannerLogoUploadUsecase(event.params);
        result.fold(
              (failure) => emit(OrganizationSettingFail(failure)),
              (role) {
            emit(UploadHomeBannerImageSuccess(role));
          },
        );
      } catch (e) {
        emit(OrganizationSettingFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
}
