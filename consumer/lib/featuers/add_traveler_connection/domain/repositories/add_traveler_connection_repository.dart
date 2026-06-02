import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/add_traveler_connection/data/models/AddTravelerConnectionResponse.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/use_cases/add_traveler_connection_usecase.dart';
import '../../../../core/error/failures.dart';
import '../../../signup/data/models/user/signup_response.dart';

abstract class AddTravelerConnectionRepository {
  Future<Either<Failure, AddTravelerConnectionResponse>> addConnection(AddConnectionParams prams);

}
