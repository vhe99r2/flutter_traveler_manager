import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/createSubcollection/Create_subcollection_response.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/create_subcollection_usecase.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class UpdateSubCollectionUsecase
    implements UseCase<CreateSubcollectionResponse, UpdateSubCollectionParams> {
  final SubCollectionListRepository repository;
  UpdateSubCollectionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSubcollectionResponse>> call(
      UpdateSubCollectionParams params) async {
    return await repository.updateSubCollection(params, params.updateId);
  }
}

class UpdateSubCollectionParams {
  final UpdateCollectionSubCollectionParams subCollection;
  final int updateId;
  UpdateSubCollectionParams(
      {required this.subCollection, required this.updateId});
}
