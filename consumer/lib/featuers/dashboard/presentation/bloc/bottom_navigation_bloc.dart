import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/signup/domain/use_cases/get_cached_user_usecase.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/domain/use_cases/check_background_servic_running_use_case.dart';
import '../../../explore/domain/use_cases/get_change_location_use_case.dart';
import '../../../explore/domain/use_cases/get_regional_site_usecase.dart';
import '../../domain/use_cases/get_cached_clear_usecase.dart';
import '../../domain/use_cases/get_cached_user_usecase.dart';

part 'bottom_navigation_event.dart';
part 'bottom_navigation_state.dart';

class BottomNavigationBloc extends Bloc<BottomNavigationEvent, BottomNavigationState> {
  final DashboardGetCachedUserUseCase _getCachedUserUseCase;
  final ClearCachedUserUseCase _clearCachedUseCase;
  final GetRegionalSitesUseCase _getRegionalSitesUseCase;
  final GetChangeLocationUseCase watchLocationUseCase;
  final CheckBackgroundServiceRunningUseCase _backgroundServiceRunningUseCase;
  bool isUpdateProfileHomeRefresh = false;
  bool isUpdateProfileMeRefresh = false;
  bool isPaymentRefresh = false;
  bool isLoginSuccess = false;
  bool shouldShowAd = false;
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;
  StreamSubscription<Position>? _posSub;

  BottomNavigationBloc(this._getCachedUserUseCase, this._clearCachedUseCase,this._backgroundServiceRunningUseCase,this._getRegionalSitesUseCase,this.watchLocationUseCase) : super(BottomNavigationInitial()) {
    on<AfterLoginEvent>((event, emit) {
      isLoginSuccess = true;
      emit(AfterLoginState());
    });
    on<CheckBackgroundServiceRunningEvent>(_onCheckBackgroundServiceRunning);
    on<CheckForRegionalSites>(_onCheckForRegionalSites);
    on<StopLocationTracking>(_stopLocationTracking);
    on<UpdateNotificationCountEvent>((event, emit){
      emit(UpdateNotificationCountState(event.count));
    });
    on<UpdateNotificationCountFcmEvent>((event, emit){
      emit(UpdateNotificationCountFcmState(event.count));
    });
    on<StartLocationTracking>((event, emit){
      if(_posSub!=null) return;


      final LocationSettings settings=_platformSettings(
          androidAccuracy: LocationAccuracy.best, // or high
          distanceFilter: 1000, // meters
         interval: const Duration(minutes: 59)
      );
      final stream = Geolocator.getPositionStream(locationSettings: settings);

      _posSub =  stream.listen(
              (pos) =>add(_OnPositionChanged(pos)) ,
          onError: (e, st) => emit(DashboardUserLoggedFail(ExceptionFailure(e.toString()))),
          cancelOnError: false,
      );
    });
    on<StartGeolocationRequested>((event, emit){
      if(_posSub!=null){
          if(_posSub!.isPaused){
            _posSub!.resume();
          }
          return;
      }
      final LocationSettings settings=_platformSettings(
          androidAccuracy: LocationAccuracy.best, // or high
          distanceFilter: 1000, // meters
          interval: const Duration(minutes: 59)
      );
      final stream = Geolocator.getPositionStream(locationSettings: settings);

      _posSub =  stream.listen(
            (pos) =>add(_OnPositionChanged(pos)) ,
        onError: (e, st) => emit(DashboardUserLoggedFail(ExceptionFailure(e.toString()))),
        cancelOnError: false,
      );
    });

    on<_OnPositionChanged>((event, emit) {
      print("Location data ${event.position.latitude}  --${event.position.longitude} ");
      emit(GetChangeLocationState(event.position));
    });
    on<OnTabClickEvent>((event, emit) async {
      _selectedIndex = event.selectedIndex;
      emit(OnTabClick(event.selectedIndex));
      if (event.selectedIndex == 0) {
        add(CheckUserLoginEvent());
        emit(RefreshExploreState());
      }
    });

    on<DistanceSettingEvent>((event, emit) {
      isPaymentRefresh = true;
      emit(DistanceSettingState());
    });

    on<CheckUserLoginEvent>((event, emit) async {
      try {
        final result = await _getCachedUserUseCase(NoParams());
        result.fold(
              (failure) => emit(DashboardUserLoggedFail(failure)),
              (token) {
            isLoginSuccess = token.isNotEmpty;
            emit(UserLoginSuccessState(token));
          },
        );
      } catch (e) {
        emit(DashboardUserLoggedFail(CacheFailure()));
      }
    });

    on<CheckUserLogOutEvent>((event, emit) async {
      try {
        final result = await _clearCachedUseCase(NoParams());
        result.fold(
              (failure) => emit(DashboardUserLoggedFail(failure)),
              (_) {
            isLoginSuccess = false;
            emit(AfterLogOutState());
          },
        );
      } catch (e) {
        emit(DashboardUserLoggedFail(ExceptionFailure(unKnowErrorMessage)));
      }
    });

    on<ShowAdAfterDoneEvent>((event, emit) {
      shouldShowAd = true;
      emit(ShowAdAfterDoneState());
    });
  }



  void _onCheckForRegionalSites(
      CheckForRegionalSites event,
      Emitter<BottomNavigationState> emit) async {
    try {
      emit(RegionalSitesCheckInProgress());

      final result = await _getRegionalSitesUseCase(
        RegionalSitesParams(
            latitude: event.currentPosition.latitude,
            longitude: event.currentPosition.longitude,
            radius: 12,
            isNotification: event.isNotification// Same radius as your main search
        ),
      );

      result.fold(
            (failure) => emit(RegionalSitesCheckFailed(failure.toString())),
            (sites) {
          print("Regional sites found: ${sites.length}");
          if (sites.isNotEmpty) {
            emit(RegionalSitesFound(sites,event.isNotification));
            // Show notification for each site
          }
          //_lastCheckedPosition = event.currentPosition;
        },
      );
    } catch (e) {
      emit(RegionalSitesCheckFailed(e.toString()));
    }
  }


  void _onCheckBackgroundServiceRunning(CheckBackgroundServiceRunningEvent event, Emitter<BottomNavigationState> emit) async {
    try {
     // emit(LoadingState());
      final result = await _backgroundServiceRunningUseCase();
      result.fold(
            (failure) => emit(DashboardUserLoggedFail(failure)),
            (isRunning) {
         // emit(CheckBackgroundServiceRunningState(isRunning));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DashboardUserLoggedFail(ExceptionFailure(e.toString())));
    }
  }


  void _stopLocationTracking(StopLocationTracking event,Emitter<BottomNavigationState> emit )async{
    await _posSub?.cancel();
    _posSub=null;
    await Future.delayed(const Duration(milliseconds: 250));
    print("Stop----->");
  }

  LocationSettings _platformSettings({
    required LocationAccuracy androidAccuracy,
    required int distanceFilter,
    required Duration interval,
  }) {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: androidAccuracy,
        distanceFilter: distanceFilter,
        intervalDuration: interval,
        foregroundNotificationConfig:  ForegroundNotificationConfig(
          notificationTitle: 'Tracking your location',
          notificationText: 'App is collecting location in background',
          notificationIcon: AndroidResource(
              name: 'launcher_icon', defType: 'mipmap'),
          enableWakeLock: true,
        ),
      );
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: distanceFilter,
        pauseLocationUpdatesAutomatically: true,
        activityType: ActivityType.fitness,
        showBackgroundLocationIndicator: false,
      );
    } else {
      return LocationSettings(
        accuracy: androidAccuracy,
        distanceFilter: distanceFilter,
      );
    }
  }

}
