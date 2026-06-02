import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_event.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_state.dart';

class OrganizationsItemBloc
    extends Bloc<OrganizationsItemEvent, OrganizationsItemState> {
  bool isGrid = true;
  final DeleteOrganizationsItemUsecase deleteOrganizationsItemUsecase;
  final GetOrganizationsItemUsecases _organizationsItemUsecases;

  String? editItem;
  int pageSize = 10;
  String search = "";
  int totalItems = 0;
  int totalPage = 1;
  int currentPage = 1;

  OrganizationsItemBloc(
      this.deleteOrganizationsItemUsecase, this._organizationsItemUsecases)
      : super(OrganizationsItemInitial()) {
    // on<UpdateFilesEvent>(onUpdateOrganizationsItem);
    on<DeleteFilesEvent>(onDeleteOrganizationsItem);
    on<GetOrganizationsItemEvent>(getConnectedOrganizationsItem);

    on<ToggleViewEvent>((event, emit) {
      emit(OrganizationsItemUpdated(isGrid: isGrid, selectedFiles: []));
    });
  }

  getConnectedOrganizationsItem(GetOrganizationsItemEvent event,
      Emitter<OrganizationsItemState> emit) async {
    try {
      if (currentPage == 1) {
        emit(OrganizationsItemLoading());
      }

      final result = await _organizationsItemUsecases(GetOrganizationsParam(
          page: currentPage.toString(),
          limit: pageSize.toString(),
          search: search));
      result.fold(
        (failure) => emit(OrganizationsItemFailure(
          failure,
        )),
        (user) {
          emit(GetOrganizationsItemSuccess(
              connectedOrganizationsItemResponse: user.data!.items!));
          totalItems = user.data?.meta?.totalItems ?? 0;
          totalPage = user.data?.meta?.totalPages ?? 0;
          currentPage = user.data?.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(OrganizationsItemFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeleteOrganizationsItem(
      DeleteFilesEvent event, Emitter<OrganizationsItemState> emit) async {
    try {
      emit(OrganizationsItemLoading());
      final result = await deleteOrganizationsItemUsecase(
          DeleteOrganizationsItemParams(colleactionId: 0));
      result.fold(
        (failure) => emit(OrganizationsItemFailure(
          failure,
        )),
        (user) => emit(AttachmenSuccess()),
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(MediaFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }
}
