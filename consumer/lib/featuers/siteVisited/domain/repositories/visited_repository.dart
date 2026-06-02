import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/siteVisited/domain/use_cases/get_visited_usecase.dart';

import '../../../../core/error/failures.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';


abstract class VisitedRepository {
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getFavoritesList(GetVisitedParams params);
}