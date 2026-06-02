import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/user_connection_response.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';

class RemoveConnectionTravelersItemUsecase
    implements
        UseCase<UserConnectionData, RemoveConnectionTravelersItemParams> {
  final TravelersItemRepository repository;
  RemoveConnectionTravelersItemUsecase(this.repository);

  @override
  Future<Either<Failure, UserConnectionData>> call(
      RemoveConnectionTravelersItemParams params) {
    return repository.onRemoveConnectionTravelersItem(
        params, params.connectionId);
  }
}

class RemoveConnectionTravelersItemParams {
  final int connectionId;
  RemoveConnectionTravelersItemParams({required this.connectionId});
}
