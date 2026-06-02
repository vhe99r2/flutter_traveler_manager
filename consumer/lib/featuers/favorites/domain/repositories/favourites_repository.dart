import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';

import '../../../../core/error/failures.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';
import '../use_cases/get_favourites_usecase.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getFavoritesList(GetFavouritesParams params);
}