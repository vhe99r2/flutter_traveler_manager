import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/direction/data/models/RouteDirectionResponse.dart';
import 'package:tmo_institution/features/direction/domain/use_cases/get_steps_use_case.dart';

import '../../../../core/error/failures.dart';
import '../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../sitePreview/domain/use_cases/site_preview_usecase.dart';
import '../../domain/use_cases/get_shortes_path_use_case.dart';

part 'direction_screen_event.dart';
part 'direction_screen_state.dart';

class DirectionScreenBloc
    extends Bloc<DirectionScreenEvent, DirectionScreenState> {
  final GetShortesPreviewPathUseCase _getShortesPathUseCase;
  final GetStepsUseCase _getStepsUseCase;
  final SitePreviewUseCase _sitePreviewUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;

  DirectionScreenBloc(this._getShortesPathUseCase, this._getStepsUseCase,
      this._sitePreviewUseCase, this._getCurrentLocationUseCase)
      : super(DirectionScreenInitial()) {
    on<DirectionScreenEvent>((event, emit) {});
    on<GetDirectionEvent>(_onGetDirection);
    on<GetShortestPathEvent>(_onGetShortestRoute);
    on<FetchCurrentLocationEvent>(_onGetCurrentLocation);
    on<AddMarkerEvent>(_onAddMarker);
    on<UpdateCurrentMarkerEvent>(_onUpdateCurrentMarker);
    on<OnIndexChange>((event, emit) {
      emit(OnIndexChangeState(event.index));
    });

    on<SitePreviewGetDataEvent>((event, emit) async {
      try {
        emit(SiteDetailsLoading());
        final result = await _sitePreviewUseCase(event.id);
        result.fold(
          (failure) => emit(SiteDetailsError(failure)),
          (user) => emit(SiteDetailsLoaded(user)),
        );
      } catch (e) {
        emit(SiteDetailsError(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }

  void _onGetDirection(
      GetDirectionEvent event, Emitter<DirectionScreenState> emit) async {
    try {
      emit(DirectionLoading());
      final result = await _getStepsUseCase(event.params);
      result.fold(
        (failure) => emit(DirectionError(failure)),
        (user) => emit(DirectionLoaded(user)),
      );
    } catch (e) {
      emit(DirectionError(ExceptionFailure(e.toString())));
    }
  }

  void _onGetShortestRoute(
      GetShortestPathEvent event, Emitter<DirectionScreenState> emit) async {
    try {
      emit(ShortesRouteLoading());
      final result = await _getShortesPathUseCase(event.params);
      result.fold(
        (failure) => emit(ShortesRouteError(failure)),
        (user) => emit(ShortesRouteLoaded(user)),
      );
    } catch (e) {
      emit(ShortesRouteError(ExceptionFailure(e.toString())));
    }
  }

  void _onAddMarker(
      AddMarkerEvent event, Emitter<DirectionScreenState> emit) async {
    emit(Addmarker(event.marker));
  }

  void _onUpdateCurrentMarker(UpdateCurrentMarkerEvent event,
      Emitter<DirectionScreenState> emit) async {
    emit(UpdateCurrentMarker(event.marker));
  }

  void _onGetCurrentLocation(FetchCurrentLocationEvent event,
      Emitter<DirectionScreenState> emit) async {
    try {
      emit(LoadingState());
      final result = await _getCurrentLocationUseCase();
      result.fold(
        (failure) => emit(DataFetchFail(failure)),
        (position) {
          emit(FetchCurrentLocationState(position));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }
}
