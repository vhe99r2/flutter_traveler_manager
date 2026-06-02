import 'package:dartz/dartz.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repository/version_repository.dart';





class GetVersionUsecase implements UseCase<PackageInfo, NoParams> {
  final VersionRepository repository;
  GetVersionUsecase(this.repository);
  @override
  Future<Either<Failure, PackageInfo>> call(NoParams params) async {
    print("use case--->>");
    return await repository.getAppVersion();
  }
}
