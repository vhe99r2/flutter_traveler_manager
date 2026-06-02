import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/home_my_travels/data/models/home_my_travels_response.dart';
import 'package:tmo/featuers/home_my_travels/domain/repositories/repositories.dart';

class GetHomeMyTravelsUsecase
    implements UseCase<GetHomeMyTravelsResponse, GetHomeMyTravelsParams> {
  final HomeMyTravelsRepository repository;
  GetHomeMyTravelsUsecase(this.repository);

  @override
  Future<Either<Failure, GetHomeMyTravelsResponse>> call(
      GetHomeMyTravelsParams params) {
    return repository.onGetHomeMyTravels(params);
  }
}

class GetHomeMyTravelsParams {
  final String year;
  GetHomeMyTravelsParams({required this.year});
  toJson() {
    return {"year": year};
  }
}
