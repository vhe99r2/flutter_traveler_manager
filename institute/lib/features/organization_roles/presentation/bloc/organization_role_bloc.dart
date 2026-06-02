import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/delete_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_detail_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/update_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_event.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_state.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/new/OrganizationRoleDataItems.dart';
import '../../data/models/organization_role/Create_organization_role_response.dart';
import '../../domain/use_cases/create_organization_role_usecase.dart';
import '../../domain/use_cases/get_organization_role_usecase.dart';

class OrganizationRoleBloc
    extends Bloc<OrganizationRoleEvent, OrganizationRoleState> {
  final GetOrganizationRoleUsecase _organizationRoleUsecase;
  final GetOrganizationRoleDetailUsecase _organizationRoleDetailUsecase;
  final CreateOrganizationRoleUsecase _createOrganizationRoleUsecase;
  final UpdateOrganizationRoleUsecase _updateOrganizationRoleUsecase;
  final DeleteOrganizationRoleUsecase _deleteOrganizationRoleUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  OrganizationRoleDataItems? editObj;
  // List<ModuleRole> editModuleRoles = [];

  OrganizationRoleBloc(
      this._organizationRoleUsecase,
      this._organizationRoleDetailUsecase,
      this._createOrganizationRoleUsecase,
      this._updateOrganizationRoleUsecase,
      this._deleteOrganizationRoleUsecase)
      : super(OrganizationRoleInitial()) {
    on<OrganizationRoleGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationRoleLoading());
        final result = await _organizationRoleUsecase(
            OrganizationRoleCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(OrganizationRoleFail(failure)),
          (role) {
            emit(OrganizationRoleSuccess(role.data?.items));
            totalPage = role.data?.meta?.totalPages ?? 0;
            currentPage = role.data?.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationRoleFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<OrganizationRoleDetailGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationRoleLoading());
        final result = await _organizationRoleDetailUsecase(
            OrganizationRoleDetailParams(id: (editObj?.id?.toInt() ?? 0)));
        result.fold(
          (failure) => emit(OrganizationRoleFail(failure)),
          (Role) {
            emit(OrganizationRoleDetailSuccess(Role.data));
            // totalPage = Role!.data!.meta?.totalPages ?? 0;
            // currentPage = Role.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationRoleFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });

    on<CreateOrganizationRoleEvent>(_onCreateOrganizationRole);
    on<UpdateOrganizationRoleEvent>((event, emit) async {
      try {
        emit(OrganizationRoleLoading());
        final result = await _updateOrganizationRoleUsecase(
            UpdateOrganizationRoleParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(OrganizationRoleFail(failure)),
          (Role) {
            emit(UpadteOrganizationRoleSuccess(Role.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(OrganizationRoleFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteOrganizationRoleEvent>((event, emit) async {
      try {
        emit(OrganizationRoleLoading());
        final result = await _deleteOrganizationRoleUsecase(
            DeleteOrganizationRoleParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(OrganizationRoleFail(failure)),
          (Role) {
            emit(DeleteOrganizationRoleSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(OrganizationRoleFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onCreateOrganizationRole(CreateOrganizationRoleEvent event,
      Emitter<OrganizationRoleState> emit) async {
    try {
      emit(OrganizationRoleLoading());
      final result = await _createOrganizationRoleUsecase(event.params);
      result.fold(
        (failure) => emit(OrganizationRoleFail(failure)),
        (Role) {
          emit(CreateOrganizationRoleSuccess(Role.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationRoleFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
