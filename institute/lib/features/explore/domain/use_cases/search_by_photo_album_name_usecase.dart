import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class SearchByPhotoAlbumNameUsecase {
  final LocationRepository repository;
  SearchByPhotoAlbumNameUsecase(this.repository);
  Future<Either<Failure, TmoSiteNearByLocationResponse>> call(
      SearchByPhotoAlbumNameParams params) async {
    return await repository.searchByPhotoAlbumName(params);
  }
}

// class SearchByPhotoAlbumNameParams extends Equatable {
//   final num latitude;
//   final num longitude;
//   final String search;
//   const SearchByPhotoAlbumNameParams(
//       {required this.latitude, required this.longitude, required this.search});
//
//   Map<String, dynamic> toJson() => {
//         "latitude": latitude,
//         "longitude": longitude,
//         "photo_album_name": search
//       };
//
//   @override
//   // TODO: implement props
//   List<Object?> get props => [latitude, longitude];
// }
class SearchByPhotoAlbumNameParams {
  final String photoAlbumName;
  final int page;
  final int limit;
  final double latitude;
  final double longitude;
  final int radius;

  SearchByPhotoAlbumNameParams({
    required this.photoAlbumName,
    required this.page,
    required this.limit,
    required this.latitude,
    required this.longitude,
    required this.radius,
  });

  // Query parameters only
  Map<String, dynamic> toQueryParams() => {
    'page': 1,
    'limit': 10,
    'photo_album_name': photoAlbumName,

  };

  // Data/body only
  Map<String, dynamic> toBody() => {
    'latitude': latitude,
    'longitude': longitude,
    'radius': 12,
  };
}
