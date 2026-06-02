import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/models/checkProgress/CheckTaksProgressResponse.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/repositories/repositories.dart';

class GetTaskPhotoStatusUsecases
    implements UseCase<CheckTaskProgressResponse, String> {
  final CollectionCreateThreeDimensionRepository repository;
  GetTaskPhotoStatusUsecases(this.repository);

  @override
  Future<Either<Failure, CheckTaskProgressResponse>> call(String params) {
    return repository.onGetTaskStatus(params);
  }
}
