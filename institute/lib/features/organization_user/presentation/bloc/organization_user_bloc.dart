import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDataItems.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/delete_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_admin_modules_usecase%20copy.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_detail_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/update_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_event.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_state.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../collection/collection_item/domain/usecases/check_plan_access_usecase.dart';
import '../../data/models/OrganizationUserResponse.dart';
import '../../domain/use_cases/create_organization_user_usecase.dart';
import '../../domain/use_cases/get_organization_user_usecase.dart';

class OrganizationUserBloc
    extends Bloc<OrganizationUserEvent, OrganizationUserState> {
  final GetOrganizationUserUsecase _organizationUserUsecase;
  final GetOrganizationUserDetailUsecase _organizationUserDetailUsecase;
  final GetOrganizationUserAdminModulesUsecase
  _organizationUserAdminModulesUsecase;
  final CreateOrganizationUserUsecase _createOrganizationUserUsecase;
  final UpdateOrganizationUserUsecase _updateOrganizationUserUsecase;
  final DeleteOrganizationUserUsecase _deleteOrganizationUserUsecase;
  final CheckPlanAccessUsecase _checkPlanAccessUsecase;


  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  OrganizationUserDataItems? editObj;
  OrganizationUserItem? changeObjData;

  List<ModuleUser> editModuleUsers = [];

  OrganizationUserBloc(this._organizationUserUsecase,
      this._organizationUserDetailUsecase,
      this._organizationUserAdminModulesUsecase,
      this._createOrganizationUserUsecase,
      this._updateOrganizationUserUsecase,
      this._deleteOrganizationUserUsecase,
      this._checkPlanAccessUsecase)
      : super(OrganizationUserInitial()) {
    on<OrganizationUserGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationUserLoading());
        final result = await _organizationUserUsecase(
            OrganizationUserCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
              (failure) => emit(OrganizationUserFail(failure)),
              (user) {
            emit(OrganizationUserSuccess(user.items));
            totalPage = user.meta.totalPages ?? 0;
            currentPage = user.meta.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CheckAccessPlanEvent>((event, emit) async {
      try {
        emit(OrganizationUserLoading());
        final result = await _checkPlanAccessUsecase("ADD_ORG_STAFF");
        result.fold(
              (failure) => emit(OrganizationUserFail(failure)),
              (user) {
            emit(CheckAccessPlanSuccess(user.data?.status??false));
          },
        );
      } catch (e) {
        emit(OrganizationUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }

    });


    on<OrganizationUserAdminModulesGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationUserLoading());
        final result = await _organizationUserAdminModulesUsecase(NoParams());
        result.fold(
              (failure) => emit(OrganizationUserFail(failure)),
              (user) {
            emit(OrganizationUserAdminModulesSuccess(user.data!));
          },
        );
      } catch (e) {
        emit(OrganizationUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteOrganizationUserEvent>((event, emit) async {
      try {
        emit(OrganizationUserLoading());
        final result = await _deleteOrganizationUserUsecase(
            DeleteOrganizationUserParams(deleteId: event.deleteId));
        result.fold(
              (failure) => emit(OrganizationUserFail(failure)),
              (user) {
            emit(DeleteOrganizationUserSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(OrganizationUserFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

}