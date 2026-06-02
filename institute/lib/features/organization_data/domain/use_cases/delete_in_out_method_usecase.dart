import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_data/data/models/Add_in_out_method_response.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/export_file_repository.dart';

class DeleteInOutMethodUsecase
    implements UseCase<AddInOutMethodResponse, int> {
  final ExportFileRepository repository;
  DeleteInOutMethodUsecase(this.repository);

  @override
  Future<Either<Failure, AddInOutMethodResponse>> call(
      int params) async {
        return await repository.deleteINOutMethod(params);
  }
}

