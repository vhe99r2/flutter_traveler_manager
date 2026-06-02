import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/features/sitePreview/domain/repositories/site_preview_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/SiteDetailData.dart';

class GetQrcodeGeneratedUsecase implements UseCase<List<int>, QRCodeGenerationParams> {
  final SitePreviewRepository repository;
  GetQrcodeGeneratedUsecase(this.repository);

  @override
  Future<Either<Failure, List<int>>> call(QRCodeGenerationParams  param) async {



    return await repository.getQRCodeGenerated(param);
  }
}



class QRCodeGenerationParams {
  final int? siteId;
  final num? sitePhotoId;
  QRCodeGenerationParams({
    required this.siteId,
    required this.sitePhotoId,
  });

  Map<String, dynamic> toJson()  {
    final Map<String, dynamic> json = {
      'photoID': sitePhotoId,
      'siteID': siteId,
    };
    return json;
  }
}