import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/user_connection_response.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/remove_connection_attachment_usercases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/update_travelers_usecases.dart';

import '../../data/models/connected_user/ConnectedTravelerResponse.dart';
import '../usecases/get_connected_travelers_usecases.dart';

abstract class TravelersItemRepository {
  Future<Either<Failure, AddTravelersItemResponse>> onUpdateTravelersItem(
      AddTravelersItemParams params, int updateId);
  Future<Either<Failure, UserConnectionData>> onRemoveConnectionTravelersItem(
      RemoveConnectionTravelersItemParams params, int updateId);

  Future<Either<Failure, ConnectedTravelerResponse>> getConnectedTraveler(
      GetConnectionParam prams);
}
