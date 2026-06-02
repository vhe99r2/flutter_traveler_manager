import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/update_source_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/repositories/source_entity_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class UpdateSourceEntityUsecase
    implements UseCase<UpdateSourceEntityResponse, UpdateSourceEntityParams> {
  final SourceEntityRepository repository;
  UpdateSourceEntityUsecase(this.repository);

  @override
  Future<Either<Failure, UpdateSourceEntityResponse>> call(
      UpdateSourceEntityParams params) async {
    return await repository.updateSourceEntity(
        params.updatedData, params.updateId);
  }
}

class UpdateSourceEntityParams {
  final CreateSourceEntityParams updatedData;
  final int updateId;
  UpdateSourceEntityParams({required this.updatedData, required this.updateId});
}
