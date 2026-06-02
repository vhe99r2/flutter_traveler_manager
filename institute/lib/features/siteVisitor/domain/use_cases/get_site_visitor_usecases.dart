import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/siteVisitor/data/models/site_visitor_response.dart';
import 'package:tmo_institution/features/siteVisitor/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_detail_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

class GetSiteVisitorUsecases
    implements UseCase<SiteVisitorResponse, SiteVisitorParams> {
  final SiteVisitorRepository repository;
  GetSiteVisitorUsecases(this.repository);

  @override
  Future<Either<Failure, SiteVisitorResponse>> call(SiteVisitorParams params) {
    return repository.getSiteVisitors(params);
  }
}

class SiteVisitorParams extends Equatable {
  final int page;
  final int pageSize;
  final String search;
  const SiteVisitorParams(
      {required this.page,
        required this.pageSize,
        required this.search});

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page'] = page;
    map['limit'] = pageSize;

    if (search.isNotEmpty) {
      map['search'] = search;
    }


    return map;
  }

  @override
  List<Object?> get props => [page, pageSize, search];
}