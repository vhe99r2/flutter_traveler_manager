import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/favorites/data/data_sources/favourites_remote_data_source.dart';
import 'package:tmo/featuers/favorites/domain/repositories/favourites_repository.dart';
import 'package:tmo/featuers/favorites/domain/use_cases/get_favourites_usecase.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';

class TmoFavouritesSitesRepoImpl implements FavoritesRepository {
  final FavouritesRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  TmoFavouritesSitesRepoImpl({
    required this.remoteDataSource,
    required this.networkInfo
  });

  @override
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getFavoritesList(GetFavouritesParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse= await remoteDataSource.getFavoriteSites(params);
      return Right(remoteResponse);
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}

