import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/SpecificUserSearchResponse.dart';

abstract class SpecificUserRepository {
  Future<Either<Failure, SpecificUserSearchResponse>> getUsers(String email);
}
