import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/home_my_travels/data/models/connection_response.dart';
import 'package:tmo/featuers/home_my_travels/domain/repositories/repositories.dart';

class ActionHomeMyTravelsUsecase
    implements UseCase<HomeMyTravelsData, ActionHomeMyTravelsParams> {
  final HomeMyTravelsRepository repository;
  ActionHomeMyTravelsUsecase(this.repository);

  @override
  Future<Either<Failure, HomeMyTravelsData>> call(
      ActionHomeMyTravelsParams params) {
    return repository.onActionHomeMyTravels(params);
  }
}

class ActionHomeMyTravelsParams {
  final int HomeMyTravelsId;
  final int statusId;
  ActionHomeMyTravelsParams(
      {required this.HomeMyTravelsId, required this.statusId});
  Map<String, dynamic> toJson() {
    return {
      'HomeMyTravelsId': HomeMyTravelsId,
      'statusId': statusId,
    };
  }
}
