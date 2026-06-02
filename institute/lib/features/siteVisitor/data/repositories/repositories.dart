import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/siteVisitor/data/models/site_visitor_response.dart';
import 'package:tmo_institution/features/siteVisitor/data/sources/sources.dart';
import 'package:tmo_institution/features/siteVisitor/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/create_tmo_site_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/site_message_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_message/domain/repositories/repositories.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/use_cases/get_site_visitor_usecases.dart';

typedef _DataSourceChooser = Future<SiteVisitorResponse> Function();


class SiteVisitorRepositoryImpl implements SiteVisitorRepository {
  final SiteVisitorRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  SiteVisitorRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});



  Future<Either<Failure, SiteVisitorResponse>> _getSiteVisitors(
      _DataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }
  @override
  Future<Either<Failure, SiteVisitorResponse>> getSiteVisitors(SiteVisitorParams params) async {
    if (await networkInfo.isConnected) {
      return await _getSiteVisitors(() {
        return remoteDataSource.getSiteVisitors(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
}
}
