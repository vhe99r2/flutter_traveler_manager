import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/export_file_repository.dart';

class DownloadFileUseCase implements UseCase<String, DownloadParams> {
  final ExportFileRepository repository;
  DownloadFileUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(DownloadParams params) async {
    return await repository.downloadFile(params);
  }
}

class DownloadParams extends Equatable {
  final String? url;
  final String? savePath;
  const DownloadParams({required this.url, required this.savePath});

  Map<String, dynamic> toJson() => {"url": url, "savePath": savePath};

  @override
  List<Object?> get props => [url, savePath];
}
