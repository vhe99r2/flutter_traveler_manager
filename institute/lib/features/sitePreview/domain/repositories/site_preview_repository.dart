import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/sitePreview/data/models/SiteDetailData.dart';
import '../../../../core/error/failures.dart';
import '../use_cases/get_qrcode_generated_usecase.dart';

abstract class SitePreviewRepository {
  Future<Either<Failure, SiteDetailData>> getSiteDetail(int id);
  Future<Either<Failure, List<int>>> getQRCodeGenerated(QRCodeGenerationParams params);
  Future<Either<Failure, String>> getAccessToken();
}
