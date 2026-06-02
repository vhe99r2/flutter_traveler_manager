import 'dart:async';
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';
import 'package:tmo/featuers/explore/data/models/defaulte_location/defaulte_location_data.dart';
import 'package:tmo/featuers/explore/data/models/payment_models/Generate_payment_intent_response.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/data/models/Meta.dart';
import 'package:tmo/featuers/explore/domain/use_cases/generate_payment_intent_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_default_location_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_qr_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_near_by_sites_use_case.dart';

import '../../../../core/error/failures.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../siteMapPreview/domain/usecase/get_Site_preview_by_id_usecase.dart';
import '../../data/models/invite_site_contact/Invite_site_contact_response.dart';
import '../../data/models/invite_tmo_qr/invite_tmo_site_qr_reponse.dart';
import '../../data/models/near_by_location_response.dart';
import '../../data/models/ticket_invite_response.dart';
import '../../domain/use_cases/check_payment_status_usecase.dart';
import '../../domain/use_cases/get_Site_preview_encripted_id_usecase.dart';
import '../../domain/use_cases/get_current_location_use_case.dart';
import '../../domain/use_cases/search_by_photo_album_name_usecase.dart';
part 'explore_event.dart';
part 'explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetNearBySitesUseCase _getNearBySitesUseCase;
  final GetInviteTmoQrUseCase _getInviteTmoQrUseCase;
  final GetInviteTmoEmailUseCase _getInviteTmoEmailUseCase;
  final GeneratePaymentIntentUseCase  _paymentIntentUseCase;
  final SearchByPhotoAlbumNameUsecase _searchByPhotoAlbumNameUsecase;
  final CheckPaymentStatusUseCase _checkPaymentStatusUseCase;
  final GetSitePreviewUseCase _getSitePreviewUseCase;
  final GetSitePreviewEncriptedIdUsecase _encriptedIdUsecase;
  final GetDefaultLocationUseCase _getDefaultLocationUseCase;
  late StreamSubscription bottomNavSubscription;
  bool isPaymentRefresh=false;
  bool isDistanceSettingsRefresh = false; // Add this flag
  final BottomNavigationBloc bottomNavigationBloc;
  StreamSubscription<Position>? _positionStreamSubscription;
  Position? _lastCheckedPosition;
  final double _checkDistanceThreshold = 50.0; // 50 meters
  // StreamSubscription<BottomNavigationState>? _dashboardSubscription;
  ExploreBloc(
      this._getCurrentLocationUseCase,
      this._getNearBySitesUseCase,
      this._searchByPhotoAlbumNameUsecase,
      this._getInviteTmoQrUseCase,
      this._paymentIntentUseCase,
      this._getInviteTmoEmailUseCase,
      this._checkPaymentStatusUseCase,
      this.bottomNavigationBloc,
      this._getSitePreviewUseCase,
       this._getDefaultLocationUseCase,
      this._encriptedIdUsecase
      )
      : super(ExploreInitial()) {

    bottomNavSubscription = bottomNavigationBloc.stream.listen((bottomNavState) {

      if (bottomNavState is OnTabClick) {
        // Handle tab click if needed
        if (bottomNavState.selected == 0) {
          // Explore tab selected
          print("Explore tab selected");
        }
      } else if (bottomNavState is AfterLoginState) {
        Future.delayed(const Duration(seconds: 1)).then((val) {
          add(TabChangeEvent());
        });
      } else if (bottomNavState is AfterLogOutState) {
        Future.delayed(const Duration(milliseconds: 500)).then((val) {
          add(ExploreCheckUserLoginEvent());
        });
      } else if (bottomNavState is DistanceSettingState) {
        // This is the key addition - listen for distance setting changes
        print("Distance settings changed, refreshing explore data");
        Future.delayed(const Duration(milliseconds: 300)).then((val) {
          add(RefreshExploreAfterDistanceChangeEvent());
        });
      }
    });
    on<FetchCurrentLocationEvent>(_onFetchCurrentLocation);
    on<AddMarkerBoundEvent>(_onAddMarkers);
    on<GetNearBySitesEvent>(_onGetNearbyTmoSites);
    on<GetInviteTmoQrEvent>(_onGetInviteTmoQr);
    on<GetInviteTmoEmailEvent>(_onGetInviteTmoEmail);
    on<GeneratePaymentIntentEvent>(_onGeneratePaymentIntent);
    on<SearchSitesByPhotoAlbumNameEvent>(_onSearchTmoSites);
    on<RefreshExploreAfterDistanceChangeEvent>(_onRefreshAfterDistanceChange);
    on<AddMarkerTapEvent>(_onAddTabMarkers);
    on<RefreshExploreDataEvent>(_onRefreshExploreData);
    on<TabChangeEvent>(_onTabChange);
    on<GetDefaultLocation>(_onFetchDefaultLocation);
    on<ExploreCheckUserLoginEvent>(_onExploreCheckUserLogin);
    // on<AddMarkerBoundEvent>(_onAddMarkersBound);
    on<AddMarkerListEvent>(_onAddMarkersList);
    on<LoadMoreNearBySitesEvent>(_onLoadMoreNearbyTmoSites);

    on<CheckPaymentStatusEvent>(_onCheckPaymentStatus);
    on<GetSitePreviewByDeeplinkEvent>(_onLoadSiteFromDeepLink);
    // on<StartRegionalNotificationService>(_onStartRegionalNotificationService);
    // on<StopRegionalNotificationService>(_onStopRegionalNotificationService);


    on<UpdatePaymentStatusEvent>((event,emit){
      try{
        emit(LoadingState());
        print("Data pay---> ${event.siteId}");
        isPaymentRefresh=true;
        emit(UpdatePaymentStatusState(event.siteId));
      }catch(e){
        emit(DataFetchFail(ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
  }
  void _onRefreshAfterDistanceChange(
      RefreshExploreAfterDistanceChangeEvent event,
      Emitter<ExploreState> emit) async {
    // Refresh the explore data when distance settings change
    add(FetchCurrentLocationEvent());
  }
  void _onExploreCheckUserLogin(
      ExploreCheckUserLoginEvent event,
      Emitter<ExploreState> emit) {
    // Handle user login check
    add(FetchCurrentLocationEvent());
  }
  void _onRefreshExploreData(
      RefreshExploreDataEvent event,
      Emitter<ExploreState> emit) {
    // Trigger location fetch which will then fetch nearby sites
    add(FetchCurrentLocationEvent());
  }
  void _onTabChange(
      TabChangeEvent event,
      Emitter<ExploreState> emit) {
    // Handle tab change
    add(FetchCurrentLocationEvent());
  }
  void _onFetchCurrentLocation(
      FetchCurrentLocationEvent event,
      Emitter<ExploreState> emit) async {
    try {
      emit(LoadingState());
      final result = await _getCurrentLocationUseCase();
      result.fold(
            (failure) => emit(DataFetchFail(failure)),
            (position) {
          emit(FetchCurrentLocationState(position));
          // Auto-fetch nearby sites after getting location
          add(GetNearBySitesEvent(
            NearBySitesParams(
              latitude: position.latitude,
              longitude: position.longitude,
              radius: 12,
              limit: 10,
            ),
            false,
          ));
        },
      );
    } catch (e) {
      emit(DataFetchFail(CacheFailure()));
    }
  }


  void _onFetchDefaultLocation(
      GetDefaultLocation event,
      Emitter<ExploreState> emit) async {
    try {
     // emit(LoadingState());
      final result = await _getDefaultLocationUseCase();
      result.fold(
            (failure) => emit(DataFetchFail(failure)),
            (position) {
          emit(GetDefaultLocationSuccessState(position.data!));
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure("Something went wrong. Please try again.")));
    }
  }

  void _onSearchTmoSites(SearchSitesByPhotoAlbumNameEvent event,
      Emitter<ExploreState> emit) async {
    try {
      emit(LoadingState());
      final result = await _searchByPhotoAlbumNameUsecase(event.searchKey);
      result.fold(
        (failure) => emit(DataFetchFail(failure)),
        (locationData) {
          emit(GetSearchSitesSuccessState(locationData.data!.items!));
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }
  void _onGetNearbyTmoSites(
      GetNearBySitesEvent event,
      Emitter<ExploreState> emit) async {
    try {
      if (!event.isSearchClear) {
        emit(LoadingState());
      }
      final result = await _getNearBySitesUseCase(event.nearBySitesParams);
      result.fold(
            (failure) => emit(DataFetchFail(failure)),
            (locationData) => emit(GetNearBySitesSuccessState(locationData.data!.items!, meta: locationData.data!.meta)),
      );
    } catch (e) {
      emit(DataFetchFail(CacheFailure()));
    }
  }

  void _onLoadMoreNearbyTmoSites(
      LoadMoreNearBySitesEvent event,
      Emitter<ExploreState> emit) async {
    try {
      emit(PaginationLoadingState());
      final result = await _getNearBySitesUseCase(event.nearBySitesParams);
      result.fold(
            (failure) => emit(DataFetchFail(failure)),
            (locationData) => emit(GetNearBySitesSuccessState(locationData.data!.items!, meta: locationData.data!.meta)),
      );
    } catch (e) {
      emit(DataFetchFail(CacheFailure()));
    }
  }

  void _onGetInviteTmoQr(
      GetInviteTmoQrEvent event, Emitter<ExploreState> emit) async {
    try {
      emit(LoadingState());
      final result = await _getInviteTmoQrUseCase(event.inviteTmoQrParams);
      result.fold(
        (failure) => emit(DataFetchFail(failure)),
        (locationData) {
          emit(GetInviteTmoQrState(locationData));
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }

  void _onGetInviteTmoEmail(
      GetInviteTmoEmailEvent event, Emitter<ExploreState> emit) async {
    try {
      emit(LoadingState());
      final result =
          await _getInviteTmoEmailUseCase(event.inviteTmoEmailParams);
      result.fold(
        (failure) => emit(DataFetchFail(failure)),
        (locationData) {
          emit(GetInviteTmoEmailState(locationData));
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }


  void _onGeneratePaymentIntent(
      GeneratePaymentIntentEvent event, Emitter<ExploreState> emit) async {
    try {
      emit(LoadingState());
      final result =
      await _paymentIntentUseCase(event.params);
      result.fold(
            (failure) => emit(DataFetchFail(failure)),
            (locationData) {
          emit(GeneratePaymentIntentState(locationData));
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }
  void _onAddMarkers(
      AddMarkerBoundEvent event, Emitter<ExploreState> emit) async {
    // emit(LoadingState());

    if (event.isSearch) {
      var firstLatLng = LatLng(double.parse(event.markerLatLng.first.latitude!),
          double.parse(event.markerLatLng.first.longitude!));
      var south = firstLatLng.latitude,
          north = firstLatLng.latitude,
          west = firstLatLng.longitude,
          east = firstLatLng.longitude;

      for (var i = 1; i < event.markerLatLng.length; i++) {
        var latlng = event.markerLatLng[i];
        south = min(south, double.parse(latlng.latitude!));
        north = max(north, double.parse(latlng.latitude!));
        west = min(west, double.parse(latlng.longitude!));
        east = max(east, double.parse(latlng.longitude!));
      }
      emit(AddMarkerLatLngBoundState(LatLngBounds(
          southwest: LatLng(south, west), northeast: LatLng(north, east))));
    } else {
      var firstLatLng = event.currentLatLng;
      var south = firstLatLng.latitude,
          north = firstLatLng.latitude,
          west = firstLatLng.longitude,
          east = firstLatLng.longitude;

      for (var i = 0; i < event.markerLatLng.length; i++) {
        var latlng = event.markerLatLng[i];
        south = min(south, double.parse(latlng.latitude!));
        north = max(north, double.parse(latlng.latitude!));
        west = min(west, double.parse(latlng.longitude!));
        east = max(east, double.parse(latlng.longitude!));
      }
      emit(AddMarkerLatLngBoundState(LatLngBounds(
          southwest: LatLng(south, west), northeast: LatLng(north, east))));
    }
  }

  void _onAddTabMarkers(AddMarkerTapEvent event, Emitter<ExploreState> emit) {
    //  emit(LoadingState());
    emit(OnAddTapMarker(event.marker));
  }

  void _onAddMarkersList(
      AddMarkerListEvent event, Emitter<ExploreState> emit) async {
    emit(AddMarkerListState(event.markerList));
  }


  void _onCheckPaymentStatus(
      CheckPaymentStatusEvent event,
      Emitter<ExploreState> emit) async {
    if (event.item.isFree == 1) {

    // If site is free, emit a state that will directly open the preview modal
    emit(FreeSiteState(event.item));
    return;
    }
    try {
      emit(LoadingState());
      final result = await _checkPaymentStatusUseCase(event.params);
      result.fold(
            (failure) => emit(DataFetchFail(failure)),
            (response) => emit(CheckPaymentStatusState(response, event.item)),
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }

  // void _onStartRegionalNotificationService(
  //     StartRegionalNotificationService event,
  //     Emitter<ExploreState> emit) async {
  //   _lastCheckedPosition = event.initialPosition;
  //
  //   // Start listening to position changes
  //   _positionStreamSubscription = Geolocator.getPositionStream(
  //     locationSettings: LocationSettings(
  //       accuracy: LocationAccuracy.best,
  //       // distanceFilter: _checkDistanceThreshold,
  //     ),
  //   ).listen((Position position) {
  //     add(CheckForRegionalSites(position));
  //   });
  //
  //   emit(RegionalNotificationServiceStarted());
  // }
  //
  // void _onStopRegionalNotificationService(
  //     StopRegionalNotificationService event,
  //     Emitter<ExploreState> emit) async {
  //   await _positionStreamSubscription?.cancel();
  //   _positionStreamSubscription = null;
  //   _lastCheckedPosition = null;
  //   await _regionalNotificationRepository.cancelAllRegionalNotifications();
  //   emit(RegionalNotificationServiceStopped());
  // }
  //


  Future<void> _onLoadSiteFromDeepLink(GetSitePreviewByDeeplinkEvent event, Emitter<ExploreState> emit) async {
    emit(LoadingState());
    try {
      final cleanedSiteId = event.siteId.trim().replaceAll(RegExp(r'[^\d]'), '');
      final cleanedTicketId = event.ticketId.trim().replaceAll(RegExp(r'[^\d]'), '');

      final ticketId = int.tryParse(cleanedTicketId) ?? 0;
      if (cleanedSiteId.isEmpty) {
        emit(DataFetchFail(ExceptionFailure("data not found")));
        return;
      }
      final result = await _encriptedIdUsecase(SitePreviewEncriptedParams(siteId: event.siteId,ticketId: event.ticketId ,source: event.source,userType: event.userType));
      result.fold(
            (failure){
          emit(DataFetchFail(failure));
        },
            (response) {
          if (response.data.items!.isNotEmpty) {
            emit(GetSitePreviewByDeeplinkState(response.data.items!.first, ticketId));
          } else {
            emit(DataFetchFail(ExceptionFailure('No site data found')));
          }
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }

  @override
  Future<void> close() {
    // _positionStreamSubscription?.cancel();
    bottomNavSubscription.cancel();
    return super.close();
  }
}
