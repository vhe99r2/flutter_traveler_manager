import 'package:dartz/dartz.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/error/failures.dart';

abstract class VersionRepository{
  Future<Either<Failure, PackageInfo>> getAppVersion();
}