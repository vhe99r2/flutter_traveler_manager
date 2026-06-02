import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/update_source_contact_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/repositories/source_contact_entity_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class UpdateSourceContactEntityUsecase
    implements
        UseCase<UpdateSourceContactEntityResponse,
            UpdateSourceContactEntityParams> {
  final SourceContactEntityRepository repository;
  UpdateSourceContactEntityUsecase(this.repository);

  @override
  Future<Either<Failure, UpdateSourceContactEntityResponse>> call(
      UpdateSourceContactEntityParams params) async {
    return await repository.updateSourceContactEntity(
        params.updatedData, params.updateId);
  }
}

class UpdateSourceContactEntityParams {
  final CreateSourceContactEntityParams updatedData;
  final int updateId;
  UpdateSourceContactEntityParams(
      {required this.updatedData, required this.updateId});
}
