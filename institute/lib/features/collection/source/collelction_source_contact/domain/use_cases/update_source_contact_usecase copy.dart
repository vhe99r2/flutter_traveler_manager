import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/repositories/source_contact_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/update_source_contact_respose.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class UpdateSourceContactUsecase
    implements UseCase<UpdateSourceContactResponse, UpdateSourceContactParams> {
  final SourceContactRepository repository;
  UpdateSourceContactUsecase(this.repository);

  @override
  Future<Either<Failure, UpdateSourceContactResponse>> call(
      UpdateSourceContactParams params) async {
    return await repository.updateSourceContact(
        params.updatedData, params.updateId);
  }
}

class UpdateSourceContactParams {
  final CreateSourceContactParams updatedData;
  final int updateId;
  UpdateSourceContactParams(
      {required this.updatedData, required this.updateId});
}
