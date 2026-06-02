import 'package:dartz/dartz.dart';

import 'package:package_info_plus/package_info_plus.dart';

import 'package:tmo_institution/core/error/failures.dart';

import '../../domain/repository/version_repository.dart';

class VersionRepositoryImpl implements VersionRepository{
  @override
  Future<Either<Failure, PackageInfo>> getAppVersion() async{
    try{
      return  Right(await PackageInfo.fromPlatform());
    }catch(e){
      return Left(ExceptionFailure(e.toString()));
    }

  }

}