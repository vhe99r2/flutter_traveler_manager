import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/error/failures.dart';
import '../../../signin/domain/entities/user/user.dart';
import '../repositories/location_repository.dart';

class GetChangeLocationUseCase {
  final LocationRepository repository;
  GetChangeLocationUseCase(this.repository);
  Stream<Position> call() => repository.getPositionStream();
}