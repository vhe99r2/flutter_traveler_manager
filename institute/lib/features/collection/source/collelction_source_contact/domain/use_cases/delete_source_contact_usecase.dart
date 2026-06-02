import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/repositories/source_contact_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/Create_source_contact_response.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';

class DeleteSourceContactUsecase
    implements UseCase<CreateSourceContactResponse, DeleteSourceContactParams> {
  final SourceContactRepository repository;
  DeleteSourceContactUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceContactResponse>> call(
      DeleteSourceContactParams params) async {
    return await repository.deleteSourceContact(params.deleteId);
  }
}

class DeleteSourceContactParams {
  final int deleteId;
  DeleteSourceContactParams({required this.deleteId});
}
