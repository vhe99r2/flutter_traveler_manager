import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/delete_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_admin_modules_usecase%20copy.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_detail_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/use_cases/create_organization_permission_usecase.dart';
import '../../domain/use_cases/get_organization_permission_usecase.dart';
import '../../domain/use_cases/update_organization_permission_usecase.dart';

part 'organization_permission_event.dart';
part 'organization_permission_state.dart';

class OrganizationPermissionBloc
    extends Bloc<OrganizationPermissionEvent, OrganizationPermissionState> {
  final GetOrganizationPermissionUsecase _organizationPermissionUsecase;
  final GetOrganizationPermissionDetailUsecase
      _organizationPermissionDetailUsecase;
  final GetOrganizationPermissionAdminModulesUsecase
      _organizationPermissionAdminModulesUsecase;
  final CreateOrganizationPermissionUsecase
      _createOrganizationPermissionUsecase;
  final UpdateOrganizationPermissionUsecase
      _updateOrganizationPermissionUsecase;
  final DeleteOrganizationPermissionUsecase
      _deleteOrganizationPermissionUsecase;

  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;
  OrganizationPermissionDataItems? editObj;
  List<ModulePermission> editModulePermissions = [];

  OrganizationPermissionBloc(
      this._organizationPermissionUsecase,
      this._organizationPermissionDetailUsecase,
      this._organizationPermissionAdminModulesUsecase,
      this._createOrganizationPermissionUsecase,
      this._updateOrganizationPermissionUsecase,
      this._deleteOrganizationPermissionUsecase)
      : super(OrganizationPermissionInitial()) {
    on<OrganizationPermissionGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationPermissionLoading());
        final result = await _organizationPermissionUsecase(
            OrganizationPermissionCommonListParams(
                pageSize: pageSize, page: currentPage, search: search));
        result.fold(
          (failure) => emit(OrganizationPermissionFail(failure)),
          (user) {
            emit(OrganizationPermissionSuccess(user.data));
            // totalPage = user!.data!.meta?.totalPages ?? 0;
            // currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationPermissionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<OrganizationPermissionDetailGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationPermissionLoading());
        final result = await _organizationPermissionDetailUsecase(
            OrganizationPermissionDetailParams(id: (editObj?.id ?? 0)));
        result.fold(
          (failure) => emit(OrganizationPermissionFail(failure)),
          (user) {
            emit(OrganizationPermissionDetailSuccess(user.data));
            // totalPage = user!.data!.meta?.totalPages ?? 0;
            // currentPage = user.data!.meta?.currentPage ?? 0;
          },
        );
      } catch (e) {
        emit(OrganizationPermissionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<OrganizationPermissionAdminModulesGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationPermissionLoading());
        final result =
            await _organizationPermissionAdminModulesUsecase(NoParams());
        result.fold(
          (failure) => emit(OrganizationPermissionFail(failure)),
          (user) {
            emit(OrganizationPermissionAdminModulesSuccess(user.data!));
          },
        );
      } catch (e) {
        emit(OrganizationPermissionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<CreateOrganizationPermissionEvent>(_onCreateOrganizationPermission);
    on<UpdateOrganizationPermissionEvent>((event, emit) async {
      try {
        emit(OrganizationPermissionLoading());
        final result = await _updateOrganizationPermissionUsecase(
            UpdateOrganizationPermissionParams(
                updateId: event.updateId, updatedData: event.params));
        result.fold(
          (failure) => emit(OrganizationPermissionFail(failure)),
          (user) {
            emit(UpadteOrganizationPermissionSuccess(
                user.data!, event.updateId));
          },
        );
      } catch (e) {
        emit(OrganizationPermissionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<DeleteOrganizationPermissionEvent>((event, emit) async {
      try {
        emit(OrganizationPermissionLoading());
        final result = await _deleteOrganizationPermissionUsecase(
            DeleteOrganizationPermissionParams(deleteId: event.deleteId));
        result.fold(
          (failure) => emit(OrganizationPermissionFail(failure)),
          (user) {
            emit(DeleteOrganizationPermissionSuccess(event.deleteId));
          },
        );
      } catch (e) {
        emit(OrganizationPermissionFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
  void updateEditModulePermissions(List<ModulePermission> newPermissions) {
    editModulePermissions = newPermissions;
  }
  void _onCreateOrganizationPermission(CreateOrganizationPermissionEvent event,
      Emitter<OrganizationPermissionState> emit) async {
    try {
      emit(OrganizationPermissionLoading());
      final result = await _createOrganizationPermissionUsecase(event.params);
      result.fold(
        (failure) => emit(OrganizationPermissionFail(failure)),
        (user) {
          emit(CreateOrganizationPermissionSuccess(user.data!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(OrganizationPermissionFail(ExceptionFailure(unKnowErrorMessage)));
    }
  }
}
