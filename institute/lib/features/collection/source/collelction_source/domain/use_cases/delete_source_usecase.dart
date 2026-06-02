import 'package:dartz/dartz.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';
import '../../data/models/createSource/Create_source_response.dart';
import '../repositories/source_repository.dart';

class DeleteSourceUsecase
    implements UseCase<CreateSourceResponse, DeleteSourceParams> {
  final SourceRepository repository;
  DeleteSourceUsecase(this.repository);

  @override
  Future<Either<Failure, CreateSourceResponse>> call(
      DeleteSourceParams params) async {
    return await repository.deleteSource(params.deleteId);
  }
}

class DeleteSourceParams {
  final int deleteId;
  DeleteSourceParams({required this.deleteId});
}
