import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/export_file_repository.dart';

class GenerateFileUseCase
    implements UseCase<ExportDataResponse, GenerateFileParams> {
  final ExportFileRepository repository;
  GenerateFileUseCase(this.repository);

  @override
  Future<Either<Failure, ExportDataResponse>> call(
      GenerateFileParams params) async {
    return await repository.generateFile(params);
  }
}

class GenerateFileParams extends Equatable {
  final String? export;
  final String? fileName;
  const GenerateFileParams({required this.export, required this.fileName});

  Map<String, dynamic> toJson() => {"export": export, "fileName": fileName};

  @override
  List<Object?> get props => [export, fileName];
}
