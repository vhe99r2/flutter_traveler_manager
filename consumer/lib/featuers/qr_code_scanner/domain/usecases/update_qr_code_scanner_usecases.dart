import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/add_qr_code_scanner_response.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/repositories/repositories.dart';

class AddQRCodeScannerUsecase
    implements UseCase<AddQRCodeScannerResponse, AddQRCodeScannerParams> {
  final QRCodeScannerRepository repository;
  AddQRCodeScannerUsecase(this.repository);

  @override
  Future<Either<Failure, AddQRCodeScannerResponse>> call(
      AddQRCodeScannerParams params) {
    return repository.onUpdateQRCodeScanner(params, params.colleactionId);
  }
}

class AddQRCodeScannerParams {
  final int colleactionId;
  AddQRCodeScannerParams({required this.colleactionId});
  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];

    return FormData.fromMap({
      'files': imageMultipartFiles,
    });
  }
}
