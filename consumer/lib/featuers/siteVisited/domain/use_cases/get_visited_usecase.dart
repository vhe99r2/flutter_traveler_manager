import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/featuers/favorites/domain/repositories/favourites_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';
import '../repositories/visited_repository.dart';

class GetVisitedUsecase implements UseCase<TmoSiteNearByLocationResponse, GetVisitedParams> {
  final VisitedRepository repository;
  GetVisitedUsecase(this.repository);

  @override
  Future<Either<Failure, TmoSiteNearByLocationResponse>> call(GetVisitedParams params) async {
    return await repository.getFavoritesList(params);
  }
}

class GetVisitedParams extends Equatable {
  final String page;
  final String limit;
  final String search;

  const GetVisitedParams({
    required this.page,
    required this.limit,
    required this.search
  });

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": limit, "search": search};

  @override
  // TODO: implement props
  List<Object?> get props =>  [page, limit, search];
}