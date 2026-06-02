import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/createSource/update_source_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/create_source_usecase.dart';
import '../../../../../../../core/error/failures.dart';
import '../../../../../../../core/usecases/usecase.dart';
import '../repositories/source_repository.dart';

class UpdateSourceUsecase
    implements UseCase<UpdateSourceResponse, UpdateSourceParams> {
  final SourceRepository repository;
  UpdateSourceUsecase(this.repository);

  @override
  Future<Either<Failure, UpdateSourceResponse>> call(
      UpdateSourceParams params) async {
    return await repository.updateSource(params.updatedData, params.updateId);
  }
}

class UpdateSourceParams {
  final CreateSourceParams updatedData;
  final int updateId;
  UpdateSourceParams({required this.updatedData, required this.updateId});
}
