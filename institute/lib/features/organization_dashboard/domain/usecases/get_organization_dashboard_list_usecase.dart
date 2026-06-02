import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import 'package:tmo_institution/features/organization_dashboard/domain/repositories/organization_dashboard_repository.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/organization_dashboard/Organization_dashboard_response.dart';

class GetOrganizationDashboardListUsecase
    implements
        UseCase<OrganizationDashboardResponse,
            OrganizationDashboardListParams> {
  final OrganizationDashboardRepository repository;
  GetOrganizationDashboardListUsecase(this.repository);

  @override
  Future<Either<Failure, OrganizationDashboardResponse>> call(
      OrganizationDashboardListParams params) async {
    return await repository.getOrganizationDashboardList(params);
  }
}

class OrganizationDashboardListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  final String startDate;
  final String endData;
  final String sortBy;
  final String sortOrder;
  final String filterBy;
  const OrganizationDashboardListParams(
      {required this.page,
      required this.pageSize,
      required this.search,
      required this.startDate,
      required this.endData,
      required this.sortBy,
      required this.sortOrder,
        required this.filterBy });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['page'] = page;
    map['pageSize'] = pageSize;
    // if(search.isNotEmpty){
    //   map['source_name'] =search;
    // }

    if (search.isNotEmpty) {
      map['search'] = search;
    }
    if (startDate.isNotEmpty) {
      map['start_date'] = startDate;
    }
    if (endData.isNotEmpty) {
      map['end_date'] = endData;
    }

    if (sortBy.isNotEmpty) {
      map['sortBy'] = sortBy;
    }
    if (sortOrder.isNotEmpty) {
      map['sort_order'] = sortOrder;
    }
    // Convert UI filter names to what the API expects
    // final apiFilterName = _convertFilterNameForAPI(filterBy);
    // print("line 70");
    // print(filterBy);
    // if (apiFilterName.isNotEmpty) {
      map['filter_by'] = filterBy;
    // }
    return map;
  }
  // String _convertFilterNameForAPI(String uiFilterName) {
  //   switch (uiFilterName) {
  //     case "Acquisition method":
  //       return "acquisition"; // Example - adjust to your API's expected values
  //     case "Category":
  //       return "category";
  //     case "Condition":
  //       return "condition";
  //     case "Current location":
  //       return "current";
  //     case "Items in/Items out":
  //       return "items";
  //     case "Owner":
  //       return "owner";
  //     case "Source":
  //       return "source";
  //     case "Subcollection":
  //       return "subcollection";
  //     default:
  //       return "items"; // default fallback
  //   }
  // }
  @override
  List<Object?> get props =>
      [page, pageSize, search, startDate, endData, sortBy, sortOrder];
}
