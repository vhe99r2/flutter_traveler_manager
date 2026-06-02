import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/createSubcollection/Create_subcollection_response.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/usecases/usecase.dart';

class DeleteSubCollectionUsecase
    implements UseCase<CreateSubcollectionResponse, DeleteSubCollectionParams> {
  final SubCollectionListRepository repository;
  DeleteSubCollectionUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSubcollectionResponse>> call(
      DeleteSubCollectionParams params) async {
    return await repository.deleteSubCollection(params.deleteId);
  }
}

class DeleteSubCollectionParams {
  final int deleteId;
  DeleteSubCollectionParams({required this.deleteId});
}
