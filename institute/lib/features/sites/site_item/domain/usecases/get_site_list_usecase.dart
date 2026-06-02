import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../data/models/TmoSiteResponse.dart';
import '../repositories/site_item_repository.dart';

class GetSiteListUsecase implements UseCase<TmoSiteResponse, SiteListParams> {
  final SiteItemRepository repository;
  GetSiteListUsecase(this.repository);

  @override
  Future<Either<Failure, TmoSiteResponse>> call(SiteListParams params) async {
    return await repository.getSiteList(params);
  }
}

class SiteListParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  final String sortBy;
  final String sortOrder;
  final num latitude;
  final num longitude;
  const SiteListParams(
      {required this.page,
      required this.pageSize,
      required this.search,
      required this.sortBy,
      required this.sortOrder,
      required this.latitude,
      required this.longitude});

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = pageSize;
    map['latitude'] = latitude;
    map['longitude'] = longitude;

    if (search.isNotEmpty) {
      map['search'] = search;
    }

    if (sortBy.isNotEmpty) {
      map['sortBy'] = sortBy;
    }
    if (sortOrder.isNotEmpty) {
      map['sort_order'] = sortOrder;
    }

    return map;
  }

  @override
  List<Object?> get props => [page, pageSize, search, sortBy, sortOrder, latitude, longitude];
}
