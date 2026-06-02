import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';

part 'car_animation_event.dart';
part 'car_animation_state.dart';

class CarAnimationBloc extends Bloc<CarAnimationEvent, CarTracking> {
  StreamSubscription<Position>? _positionStream;

  final List<LatLng> _carPath = [ LatLng(30.681282, 76.728067),LatLng(30.681095, 76.728213),LatLng(30.681034, 76.728315),LatLng(30.681190, 76.728573),LatLng(30.681362, 76.728834),LatLng(30.681524, 76.728703),LatLng(30.681866, 76.728432),LatLng(30.682110, 76.728219),LatLng(30.682346, 76.728008)];

  CarAnimationBloc() : super(CarTracking()) {
    on<CarAnimationEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<StartTracking>(_onStartTracking);
    on<StopTracking>(_onStopTracking);
    on<LocationUpdated>(_onLocationChanged);
  }
  void _onStartTracking(
      StartTracking event, Emitter<CarAnimationState> emit) async {
    print(" Start gggg----   ${_carPath.length}");

    // Simulated path movement
    for (LatLng point in _carPath) {
      await Future.delayed(const Duration(seconds: 3)); // Wait before moving
      add(LocationUpdated(point));
    }

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        return;
      }
    }

    // _positionStream = Geolocator.getPositionStream(
    //   locationSettings: const LocationSettings(
    //     accuracy: LocationAccuracy.high,
    //     distanceFilter: 5,
    //   ),
    // ).listen((pos) {
    //   add(LocationUpdated(LatLng(pos.latitude, pos.longitude)));
    // });

  }

  void _onStopTracking(
      StopTracking event, Emitter<CarAnimationState> emit) {
    _positionStream?.cancel();
  }

  void _onLocationChanged(
      LocationUpdated event, Emitter<CarAnimationState> emit) {
    emit(CarTracking(
      currentPosition: event.newPosition,
      previousPosition: state.currentPosition,
    ));
  }

  @override
  Future<void> close() {
    _positionStream?.cancel();
    return super.close();
  }
}
