import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/direction/domain/entities/direction_steps.dart';
import 'package:tmo_institution/features/direction/domain/repositories/direction_repository.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/RouteDirectionResponse.dart';

class GetStepsUseCase
    implements UseCase<RouteDirectionResponse, GetStepParams> {
  final DirectionRepository repository;
  GetStepsUseCase(this.repository);

  @override
  Future<Either<Failure, RouteDirectionResponse>> call(
      GetStepParams params) async {
    return await repository.getDirections(params);
  }
}

class GetStepParams extends Equatable {
  final String mode;
  final String originLat;
  final String originLng;
  final String destLat;
  final String destLng;
  final String? waypoints;

  const GetStepParams(
      {required this.mode,
      required this.originLat,
      required this.originLng,
      required this.destLat,
      required this.destLng,
      this.waypoints});

  Map<String, dynamic> toJson() => {
        "mode": mode,
        "originLat": originLat,
        "originLng": originLng,
        "destLat": destLat,
        "destLng": destLng,
      };

  @override
  List<Object?> get props => [mode, originLat, originLng, destLat, destLng];
}
