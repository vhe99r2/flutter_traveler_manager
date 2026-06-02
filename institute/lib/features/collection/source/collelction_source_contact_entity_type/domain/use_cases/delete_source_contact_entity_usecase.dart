import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/Create_source_contact_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/repositories/source_contact_entity_repository.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class DeleteSourceContactEntityUsecase
    implements
        UseCase<CreateSourceContactEntityResponse,
            DeleteSourceContactEntityParams> {
  final SourceContactEntityRepository repository;
  DeleteSourceContactEntityUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceContactEntityResponse>> call(
      DeleteSourceContactEntityParams params) async {
    return await repository.deleteSourceContactEntity(params);
  }
}

class DeleteSourceContactEntityParams {
  final int deleteId;
  final bool isContact;
  DeleteSourceContactEntityParams(
      {required this.deleteId, required this.isContact});
}
