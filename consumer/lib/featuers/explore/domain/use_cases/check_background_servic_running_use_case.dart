import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/error/failures.dart';
import '../../../signin/domain/entities/user/user.dart';
import '../repositories/location_repository.dart';

class CheckBackgroundServiceRunningUseCase {
  final LocationRepository repository;
  CheckBackgroundServiceRunningUseCase(this.repository);
  Future<Either<Failure, bool>> call() async {
    return await repository.checkBackgroundServiceRunning();
  }
}