import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/travelers_item/domain/repositories/repositories.dart';
import '../../data/models/connected_user/ConnectedTravelerResponse.dart';


class GetConnectedTravelersUsecases
    implements UseCase<ConnectedTravelerResponse, GetConnectionParam> {
  final TravelersItemRepository repository;
  GetConnectedTravelersUsecases(this.repository);

  @override
  Future<Either<Failure, ConnectedTravelerResponse>> call(
      GetConnectionParam params) {
    return repository.getConnectedTraveler(params);
  }
}

class GetConnectionParam extends Equatable {
final String page;
final String limit;
final String search;

const GetConnectionParam({
required this.page,
required this.limit,
required this.search
});

Map<String, dynamic> toJson() =>
{"page": page, "pageSize": limit, "search": search};

@override
// TODO: implement props
List<Object?> get props =>  [page, limit, search];

}
