import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/ticket_invite_response.dart';
import '../repositories/location_repository.dart';

class CheckInAppPurchaseAvailabe implements UseCase<bool, NoParams> {
  final LocationRepository repository;

  CheckInAppPurchaseAvailabe(this.repository);

  @override
  Future<Either<Failure, bool>> call(
      NoParams params)  async{
    final bool result = await repository.isAvailable();
    return Future.value(Right(result));
  }
}

