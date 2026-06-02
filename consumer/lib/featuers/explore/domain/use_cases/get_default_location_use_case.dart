import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/defaulte_location/defaulte_location_response.dart';

import '../../../../core/error/failures.dart';
import '../../../signin/domain/entities/user/user.dart';
import '../repositories/location_repository.dart';

class GetDefaultLocationUseCase {
  final LocationRepository repository;

  GetDefaultLocationUseCase(this.repository);

  Future<Either<Failure, DefaultLocationResponse>> call() async {
    return await repository.getDefaultLocation();
  }
}