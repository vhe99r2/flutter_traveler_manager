import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/repositories/repositories.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';
import '../../data/models/QRCodeScanner/QRCodeScannerResponse.dart';

class GetQRCodeScannerUsecases
    implements UseCase<QRCodeScannerResponse, GetQRCodeScannerParam> {
  final QRCodeScannerRepository repository;
  GetQRCodeScannerUsecases(this.repository);

  @override
  Future<Either<Failure, QRCodeScannerResponse>> call(
      GetQRCodeScannerParam params) {
    return repository.getQRCodeScanner(params);
  }
}

class GetQRCodeScannerParam extends Equatable {
  final String page;
  final String limit;
  final String search;

  const GetQRCodeScannerParam(
      {required this.page, required this.limit, required this.search});

  Map<String, dynamic> toJson() =>
      {"page": page, "pageSize": limit, "search": search};

  @override
// TODO: implement props
  List<Object?> get props => [page, limit, search];
}
