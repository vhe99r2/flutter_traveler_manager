import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListResponse.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class GetSubCollectionListUsecase
    implements UseCase<SubCollectionListResponse, CollectionCommonListParams> {
  final SubCollectionListRepository repository;
  GetSubCollectionListUsecase(this.repository);

  @override
  Future<Either<Failure, SubCollectionListResponse>> call(
      CollectionCommonListParams params) async {
    return await repository.getSubCollection(params);
  }
}
