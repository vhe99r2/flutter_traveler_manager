import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerData.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/repositories/repositories.dart';

class RemoveQRCodeScannerUsecase
    implements UseCase<QRCodeScannerData, RemoveQRCodeScannerParams> {
  final QRCodeScannerRepository repository;
  RemoveQRCodeScannerUsecase(this.repository);

  @override
  Future<Either<Failure, QRCodeScannerData>> call(
      RemoveQRCodeScannerParams params) {
    return repository.onRemoveQRCodeScanner(params, params.connectionId);
  }
}

class RemoveQRCodeScannerParams {
  final int connectionId;
  RemoveQRCodeScannerParams({required this.connectionId});
}
