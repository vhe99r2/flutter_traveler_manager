import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_my_travels/data/models/connection_response.dart';
import 'package:tmo/featuers/home_my_travels/data/models/home_my_travels_response.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/action_home_my_travels_usercases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';

abstract class HomeMyTravelsRepository {
  Future<Either<Failure, GetHomeMyTravelsResponse>> onGetHomeMyTravels(
      GetHomeMyTravelsParams params);
  Future<Either<Failure, HomeMyTravelsData>> onActionHomeMyTravels(
      ActionHomeMyTravelsParams params);
}
