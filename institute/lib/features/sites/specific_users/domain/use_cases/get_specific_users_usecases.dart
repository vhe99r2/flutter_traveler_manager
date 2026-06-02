import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/specific_users/domain/repositories/specific_user_repository.dart';
import '../../data/models/SpecificUserSearchResponse.dart';

class GetSpecificUsersUsecases
    implements UseCase<SpecificUserSearchResponse, String> {
  final SpecificUserRepository repository;
  GetSpecificUsersUsecases(this.repository);

  @override
  Future<Either<Failure, SpecificUserSearchResponse>> call(String email) {
    return repository.getUsers(email);
  }
}
