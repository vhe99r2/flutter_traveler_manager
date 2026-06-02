import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/download_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/generate_file_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../data/models/Add_in_out_method_response.dart';
import '../use_cases/add_in_out_method_usecase.dart';

abstract class ExportFileRepository {
  Future<Either<Failure, ExportDataResponse>> generateFile(
      GenerateFileParams params);
  Future<Either<Failure, String>> downloadFile(DownloadParams params);
  Future<Either<Failure, AddInOutMethodResponse>> addINOutMethod(AddInOutMethodParams params);
  Future<Either<Failure, AddInOutMethodResponse>> editINOutMethod(AddInOutMethodParams params);
  Future<Either<Failure, AddInOutMethodResponse>> deleteINOutMethod(int params);
}
