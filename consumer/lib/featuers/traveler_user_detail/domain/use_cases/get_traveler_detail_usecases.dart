import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';

import '../../data/model/Traveler_user_detail_response.dart';
import '../repository/repositories.dart';


class GetTravelerDetailUsecases implements UseCase<TravelerUserDetailResponse, int> {
  final TravelerUserDetailRepository repository;
  GetTravelerDetailUsecases(this.repository);

  @override
  Future<Either<Failure, TravelerUserDetailResponse>> call(
      int params) {
    return repository.onGetTravelerDetail(params);
  }
}


