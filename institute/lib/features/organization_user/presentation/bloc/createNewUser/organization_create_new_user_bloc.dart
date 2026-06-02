
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/resend_oganization_user_login_email_usecase.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../data/models/OrganizationUserDataItems.dart';
import '../../../data/models/OrganizationUserDetailResponse.dart';
import '../../../data/models/OrganizationUserResponse.dart';
import '../../../domain/use_cases/create_organization_user_usecase.dart';
import '../../../domain/use_cases/get_organization_user_admin_modules_usecase copy.dart';
import '../../../domain/use_cases/get_organization_user_detail_usecase.dart';
import '../../../domain/use_cases/get_organization_user_usecase.dart';
import '../../../domain/use_cases/update_organization_user_usecase.dart';
import 'organization_create_new_user_event.dart';
import 'organization_create_new_user_state.dart';


class OrganizationCreateNewUserBloc
    extends Bloc<OrganizationCreateNewUserEvent, OrganizationCreateNewUserState> {
  final GetOrganizationUserDetailUsecase _organizationUserDetailUsecase;
  final GetOrganizationUserAdminModulesUsecase
  _organizationUserAdminModulesUsecase;
  final CreateOrganizationUserUsecase _createOrganizationUserUsecase;
  final UpdateOrganizationUserUsecase _updateOrganizationUserUsecase;
  final ResendOganizationUserLoginEmailUsecase _resendOganizationUserLoginEmailUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  OrganizationUserItem? editObj;
  OrganizationUserDataItems? changeObjData;
  List<ModuleUser> editModuleUsers = [];

  OrganizationCreateNewUserBloc(
      this._organizationUserDetailUsecase,
      this._organizationUserAdminModulesUsecase,
      this._createOrganizationUserUsecase,
      this._updateOrganizationUserUsecase,
      this._resendOganizationUserLoginEmailUsecase
      )
      : super(OrganizationCreateNewUserInitial()) {

    on<OrganizationUserDetailGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationCreateNewUserLoading());
        final result = await _organizationUserDetailUsecase(
            OrganizationUserDetailParams(id: (editObj?.user?.id ?? 0)));
        result.fold(
              (failure) => emit(OrganizationCreateNewUserFail(failure)),
              (user) {
            emit(OrganizationCreateUserDetailSuccess(user));
          },
        );
      } catch (e) {
        emit(OrganizationCreateNewUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<ResendOrgUserLoginEmailEvent>((event, emit) async {
      try {
        emit(OrganizationCreateNewUserLoading());
        final result = await _resendOganizationUserLoginEmailUsecase(event.userId);
        result.fold(
              (failure) => emit(OrganizationCreateNewUserFail(failure)),
              (user) {
            emit(ResendOrgUserLoginEmailSuccess(user));
          },
        );
      } catch (e) {
        emit(OrganizationCreateNewUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<OrganizationUserAdminModulesGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationCreateNewUserLoading());
        final result = await _organizationUserAdminModulesUsecase(NoParams());
        result.fold(
              (failure) => emit(OrganizationCreateNewUserFail(failure)),
              (user) {
            emit(OrganizationCreateUserAdminModulesSuccess(user.data!));
          },
        );
      } catch (e) {
        emit(OrganizationCreateNewUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateOrganizationUserEvent>(_onCreateOrganizationUser);
    on<UpdateOrganizationUserEvent>((event, emit) async {
      try {
        print("Undert the UpadteOrganizationUserSuccess in bloc under try");

        emit(OrganizationCreateNewUserLoading());
        final result = await _updateOrganizationUserUsecase(
            UpdateOrganizationUserParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
              (failure) {
                print("Undert the UpadteOrganizationUserSuccess in bloc uswr failure");
              emit(OrganizationCreateNewUserFail(failure));},
              (user) {
                print("Undert the UpadteOrganizationUserSuccess in bloc uswr sucees");

                emit(UpadteOrganizationUserSuccess(user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(OrganizationCreateNewUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

  }


  void _onCreateOrganizationUser(CreateOrganizationUserEvent event, Emitter<OrganizationCreateNewUserState> emit) async {

    try {
      emit(OrganizationCreateNewUserLoading());
      final result = await _createOrganizationUserUsecase(event.params);
      print(result);

      result.fold(
            (failure) {
          print(failure);

          // Check if failure message contains "Please try again"
          if (failure is ServerFailure &&
              failure.message.contains("Please try again")) {
            // Force success state if needed
            emit(CreateOrganizationUserSuccess(
                null)); // send dummy data if needed
          } else {
            emit(OrganizationCreateNewUserFail(failure));
          }
        },
            (user) {
          emit(CreateOrganizationUserSuccess(user.data!));
        },
      );
    } catch (e) {
      print("Exception inside use case call: $e");
      debugPrint(e.toString());
      emit(OrganizationCreateNewUserFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}