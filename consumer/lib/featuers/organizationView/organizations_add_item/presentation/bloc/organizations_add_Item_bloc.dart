import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_event.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_state.dart';

class OrganizationsAddItemBloc
    extends Bloc<OrganizationsAddItemEvent, OrganizationsAddItemState> {
  final DeleteOrganizationsAddItemUsecase deleteOrganizationsAddItemUsecase;
  final GetOrganizationsAddItemUsecases _OrganizationsAddItemUsecases;

  String? editItem;
  int pageSize = 10;
  String search = "";
  int totalPage = 1;
  int currentPage = 1;

  OrganizationsAddItemBloc(this.deleteOrganizationsAddItemUsecase,
      this._OrganizationsAddItemUsecases)
      : super(OrganizationsAddItemInitial()) {
    // on<UpdateFilesEvent>(onUpdateOrganizationsAddItem);
    on<DeleteFilesEvent>(onDeleteOrganizationsAddItem);
    on<GetOrganizationsAddItemEvent>(getConnectedOrganizationsAddItem);
  }

  getConnectedOrganizationsAddItem(GetOrganizationsAddItemEvent event,
      Emitter<OrganizationsAddItemState> emit) async {
    try {
      emit(OrganizationsAddItemLoading());
      final result = await _OrganizationsAddItemUsecases(
          GetOrganizationsAddParam(
              page: currentPage.toString(),
              limit: pageSize.toString(),
              search: search));
      print(result);
      print(result.toString());
      print("LIne 39999999999999999999999999999999999");
      result.fold(
        (failure) => emit(OrganizationsAddItemFailure(
          failure,
        )),
        (user) {
          emit(GetOrganizationsAddItemSuccess(
              connectedOrganizationsAddItemResponse: user.data!.items!));
          totalPage = user.data?.meta?.totalPages ?? 0;
          currentPage = user.data?.meta?.currentPage ?? 0;
        },
      );
    } catch (e) {
      print("error  ${e.toString()}");
      emit(OrganizationsAddItemFailure(
          ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  onDeleteOrganizationsAddItem(
      DeleteFilesEvent event, Emitter<OrganizationsAddItemState> emit) async {
    try {
      emit(OrganizationsAddItemLoading());
      final result = await deleteOrganizationsAddItemUsecase(
          DeleteOrganizationsAddItemParams(colleactionId: 0));
      result.fold(
        (failure) => emit(OrganizationsAddItemFailure(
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
