import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../../data/models/Collection_location_response.dart';
import '../../data/models/createCollectionLocation/create_location_response.dart';
import '../usecases/create_location_usecase.dart';
import '../usecases/get_location_list_usecase.dart';

abstract class CollectionLocationRepository {
  Future<Either<Failure, CollectionLocationResponse>> getLocationList(
      CollectionCommonListParams params);
  Future<Either<Failure, CreateLocationResponse>> createCollectionLocation(
      CreateCollectionLocationParams params);
  Future<Either<Failure, CreateLocationResponse>> updateLocation(
      CreateCollectionLocationParams params, int updateId);
  Future<Either<Failure, CreateLocationResponse>> deleteLocation(int updateId);
}
