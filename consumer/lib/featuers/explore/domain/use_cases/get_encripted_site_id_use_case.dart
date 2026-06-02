import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/site_encription/site_encription_response.dart';
import '../repositories/location_repository.dart';

class GetEncriptedSiteIdUseCase {
  final LocationRepository repository;
  GetEncriptedSiteIdUseCase(this.repository);
  Future<Either<Failure, EncriptedSiteIdResponse>> call(
      int params) async {
    return await repository.getEncriptedSiteId(params);
  }
}

