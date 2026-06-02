import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/collectionSize/CollectionSizeData.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../signup/domain/repositories/signup_repository.dart';

class GetOrganizationCollectionSizeUsecase
    implements UseCase<CollectionSizeData, NoParams> {
  final SignupRepository repository;
  GetOrganizationCollectionSizeUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionSizeData>> call(NoParams params) async {
    return await repository.getOrganizationCollectionSize();
  }
}
