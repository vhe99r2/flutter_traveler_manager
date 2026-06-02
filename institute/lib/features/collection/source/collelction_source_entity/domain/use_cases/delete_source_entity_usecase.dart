import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/repositories/source_entity_repository.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class DeleteSourceEntityUsecase
    implements UseCase<CreateSourceEntityResponse, DeleteSourceEntityParams> {
  final SourceEntityRepository repository;
  DeleteSourceEntityUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceEntityResponse>> call(
      DeleteSourceEntityParams params) async {
    return await repository.deleteSourceEntity(params.deleteId);
  }
}

class DeleteSourceEntityParams {
  final int deleteId;
  DeleteSourceEntityParams({required this.deleteId});
}
