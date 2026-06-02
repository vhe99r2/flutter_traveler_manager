import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/add_traveler_connection/data/models/AddTravelerConnectionResponse.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/add_traveler_connection_repository.dart';


class AddTravelerConnectionUsecase implements UseCase<AddTravelerConnectionResponse, AddConnectionParams> {

  final AddTravelerConnectionRepository repository;

  AddTravelerConnectionUsecase(this.repository);

  @override
  Future<Either<Failure, AddTravelerConnectionResponse>> call(AddConnectionParams params) {
    return repository.addConnection(params);
  }
}

class AddConnectionParams  {
  final String emailOrUsername;

  const AddConnectionParams(this.emailOrUsername);
}