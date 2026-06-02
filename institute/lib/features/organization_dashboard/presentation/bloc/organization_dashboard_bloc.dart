import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/usecases/delete_organization_dashboard_list_item_usecase.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/bloc/organization_dashboard_state.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/organization_dashboard/RecentActivity.dart';
import '../../domain/usecases/get_organization_dashboard_list_usecase.dart';

part 'organizationDashboard_event.dart';

class OrganizationDashboardBloc extends Bloc<OrganizationDashboardEvent, OrganizationDashboardState> {
  final GetOrganizationDashboardListUsecase _OrganizationDashboardListUsecase;
  final DeleteOrganizationDashboardListItemUsecase _deleteOrganizationDashboardListItemUsecase;

  final List<RecentActivity> siteItemList = <RecentActivity>[];
  int pageSize = 10;
  String search = "";
  String startDate = "";
  String endData = "";
  String organization = "";
  String sortBy = "";
  String sortOrder = "";
  int totalPage = 1;
  int currentPage = 1;

  OrganizationDashboardBloc(this._OrganizationDashboardListUsecase,
      this._deleteOrganizationDashboardListItemUsecase)
      : super(OrganizationDashboardInitial()) {
    on<OrganizationDashboardEvent>((event, emit) {});

    on<OrganizationDashboardListGetDataEvent>((event, emit) async {
      try {
        emit(OrganizationDashboardListLoading());
        final result = await _OrganizationDashboardListUsecase(
            OrganizationDashboardListParams(
                page: currentPage,
                pageSize: pageSize,
                search: search,
                startDate: startDate,
                endData: endData,
                sortBy: sortBy,
                sortOrder: sortOrder,
                filterBy: event.filterBy));
        result.fold(
          (failure) => emit(OrganizationDashboardListFail(failure)),
          (user) {
            emit(OrganizationDashboardListSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(OrganizationDashboardListFail(
            ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<OrganizationDashboardDeleteDataEvent>((event, emit) async {
      try {
        emit(OrganizationDashboardListLoading());
        final result =
            await _deleteOrganizationDashboardListItemUsecase(event.id);
        result.fold(
          (failure) => emit(OrganizationDashboardListFail(failure)),
          (user) {
            emit(DeleteItemListSuccess(user));
          },
        );
      } catch (e) {
        debugPrint(e.toString());
        emit(OrganizationDashboardListFail(
            ExceptionFailure(unKnowErrorMessage)));
      }
    });
  }
}
