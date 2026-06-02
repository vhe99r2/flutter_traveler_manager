import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/RouteDirectionResponse.dart';
import '../repositories/direction_repository.dart';

class GetStepsUseCase implements UseCase<RouteDirectionResponse, GetStepParams>{
  final DirectionRepository repository;
  GetStepsUseCase(this.repository);

  Future<Either<Failure, RouteDirectionResponse>> call(GetStepParams params) async {
    return await repository.getDirections( params);
  }
}

class GetStepParams  extends Equatable{

  final String mode;
  final String originLat;
  final String originLng;
  final String destLat;
  final String destLng;
  final String? waypoints;

  GetStepParams({
    required this.mode,
    required this.originLat,
    required this.originLng,
    required this.destLat,
    required this.destLng,
    this.waypoints
  });


  Map<String, dynamic> toJson() => {
    "mode": mode,
    "originLat": originLat,
    "originLng": originLng,
    "destLat": destLat,
    "destLng": destLng,
  };

  @override
  List<Object?> get props => [mode,originLat,originLng,destLat,destLng];
}