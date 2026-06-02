import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/sources/sources.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/network/network_info.dart';
import '../../domain/repository/repositories.dart';
import '../data/remote/traveler_remote_data_source.dart';
import '../model/Traveler_user_detail_response.dart';


typedef _GetOrganizationDetailDataSourceChooser
= Future<TravelerUserDetailResponse> Function();

class TravelerUserDetailRepositoryImpl implements TravelerUserDetailRepository {
  final TraverlDetailRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  TravelerUserDetailRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, TravelerUserDetailResponse>>
  onGetTravelerDetail(int userId) async {
    if (await networkInfo.isConnected) {
      return await _getOrganizationDetail(() {
        return remoteDataSource.geTravelerDetail(userId);
      });
    } else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, TravelerUserDetailResponse>> _getOrganizationDetail(
      _GetOrganizationDetailDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

}