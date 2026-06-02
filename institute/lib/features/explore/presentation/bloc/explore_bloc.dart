import 'dart:async';
import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';
import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo_institution/features/explore/domain/use_cases/get_shortes_path_use_case.dart';
import 'package:tmo_institution/features/explore/domain/use_cases/search_by_photo_album_name_usecase.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../collection/collection_item/domain/usecases/check_plan_access_usecase.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../data/models/near_by_location_response.dart';
import '../../domain/use_cases/get_cached_user_usecase.dart';
import '../../domain/use_cases/get_current_location_use_case.dart';
import '../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../widgets/custom_marker.dart';
import '../widgets/custom_marker_Helper.dart';
import '../widgets/widget_to_map_icon.dart';

part 'explore_event.dart';
part 'explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetNearBySitesUseCase _getNearBySitesUseCase;
  final SearchByPhotoAlbumNameUsecase _searchByPhotoAlbumNameUsecase;
  final GetShortesPathUseCase _getShortesPathUseCase;
  final LocalDataTokenUseCase _localDataUserUseCase;
  final BottomNavigationBloc bottomNavigationBloc;
  late StreamSubscription bottomNavSubscription;
  final CheckPlanAccessUsecase _checkPlanAccessUsecase;

  ExploreBloc(
      this._getCurrentLocationUseCase,
      this._getNearBySitesUseCase,
      this._searchByPhotoAlbumNameUsecase,
      this._getShortesPathUseCase,
      this._localDataUserUseCase,
      this.bottomNavigationBloc,
      this._checkPlanAccessUsecase)
      : super(ExploreInitial()) {

    bottomNavSubscription = bottomNavigationBloc.stream.listen((bottomNavState) {
      if(bottomNavState is OnTabClick){
        if(bottomNavState.selected == 0){
          add(ExploreCheckUserLoginEvent());
        }
      }else if(bottomNavState is AfterLoginState){
        Future.delayed(const Duration(seconds:1)).then((val){
          add(ExploreCheckUserLoginEvent());
        });
      }else if(bottomNavState is AfterLogOutState){
        Future.delayed(const Duration(milliseconds: 5)).then((val) {
          add(ExploreCheckUserLoginEvent());
        });
      }
    });


    on<FetchCurrentLocationEvent>(_onGetCurrentLocation);
    on<AddMarkerBoundEvent>(_onAddMarkers);
    on<GetNearBySitesEvent>(_onGetNearbyTmoSites);
    on<SearchSitesByPhotoAlbumNameEvent>(_onSearchTmoSites);
    on<AddMarkerTapEvent>(_onAddTabMarkers);
    on<GetShortestRouteEvent>(_onGetShortestRoute);
    on<TabChangeEvent>((event, emit){
      emit(TabChangeState());
    });
    // In explore_bloc.dart, update the CheckUserLoginEvent handler:

    on<CheckAccessPlanEvent>((event, emit) async {
      try {
        emit(LoadingState());
        final result = await _checkPlanAccessUsecase("CREATE_SITE");
        result.fold(
              (failure) => emit(DataFetchFail(failure)),
              (user) {
            emit(CheckAccessPlanSiteSuccess(user.data?.status??false));
          },
        );
      } catch (e) {
        emit(DataFetchFail(
            ExceptionFailure("Something went wrong. Please try again.")));
      }
    });
    on<ExploreCheckUserLoginEvent>((event, emit) async {
      try {
        // emit(LoadingState());
        final result = await _localDataUserUseCase(NoParams());
        result.fold(
              (failure) => emit(UserTokenFailState(failure)),
              (user) => emit(UserTokenSuccessState(user)),
        );
      } catch (e) {
        emit(UserTokenFailState(ExceptionFailure(e.toString())));
      }
    });
    // on<CheckUserLoginEvent>((event, state) async {
    //   try {
    //     final result = await _localDataUserUseCase(NoParams());
    //     result.fold(
    //       (failure) => emit(DataFetchFail(CacheFailure())),
    //       (user) => emit(UserTokenSuccessState(user)),
    //     );
    //   } catch (e) {
    //     emit(DataFetchFail(CacheFailure()));
    //   }
    // });
  }

  void _onGetCurrentLocation(
      FetchCurrentLocationEvent event, Emitter<ExploreState> emit) async {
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

  void _onAddTabMarkers(AddMarkerTapEvent event, Emitter<ExploreState> emit) {
    emit(LoadingState());
    emit(OnAddTapMarker(event.marker));
  }

  void _onGetNearbyTmoSites(
      GetNearBySitesEvent event, Emitter<ExploreState> emit) async {
    try {
      if (event.isSearchClear) {
        emit(LoadingState());
      }
      //
      final result = await _getNearBySitesUseCase(event.nearBySitesParams);
      result.fold(
        (failure) => emit(DataFetchFail(failure)),
        (locationData) {
          emit(GetNearBySitesSuccessState(locationData.data!.items!));
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      emit(DataFetchFail(ExceptionFailure(e.toString())));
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
      debugPrint(e.toString());
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
  }

  Future<void> _onGetShortestRoute(
      GetShortestRouteEvent event, Emitter<ExploreState> emit) async {
    emit(RouteLoading());
    try {
      final result = await _getShortesPathUseCase(event.waypoints);
      result.fold(
        (failure) => emit(DataFetchFail(failure)),
        (path) {
          emit(RouteLoaded(path));
        },
      );
    } catch (e) {
      emit(RouteError(e.toString()));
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

  Future<BitmapDescriptor> getCustomIcon(String path) async {
    return SizedBox(
      height: 30,
      width: 30,
      child: Image.asset(kAppLogo),
    ).toBitmapDescriptor();
  }

  Future<Uint8List> getBytesFromWidget(Widget widget,
      {Size size = const Size(50, 50)}) async {
    final RenderRepaintBoundary repaintBoundary = RenderRepaintBoundary();

    final view = ui.PlatformDispatcher.instance.views.first;
    final pipelineOwner = PipelineOwner();
    final buildOwner = BuildOwner(focusManager: FocusManager());

    final rootNode = RenderView(
      view: view,
      configuration: const ViewConfiguration(
        physicalConstraints: BoxConstraints(maxWidth: 80, maxHeight: 60),
        logicalConstraints: BoxConstraints(maxWidth: 20, maxHeight: 20),
        devicePixelRatio: 1.0,
      ),
      child: RenderPositionedBox(child: repaintBoundary),
    );

    pipelineOwner.rootNode = rootNode;
    rootNode.prepareInitialFrame();

    final RenderObjectToWidgetElement<RenderBox> rootElement =
        RenderObjectToWidgetAdapter<RenderBox>(
      container: repaintBoundary,
      child: widget,
    ).attachToRenderTree(buildOwner);

    buildOwner.buildScope(rootElement);
    buildOwner.finalizeTree();

    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();

    final ui.Image image =
        await repaintBoundary.toImage(pixelRatio: ui.window.devicePixelRatio);
    final ByteData? byteData =
        await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  Future<Uint8List?> _getBytesFromUrl(String url, int width) async {
    try {
      ByteData data = await NetworkAssetBundle(Uri.parse(url)).load(url);
      ui.Codec codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(),
        targetWidth: width,
      );
      ui.FrameInfo fi = await codec.getNextFrame();
      return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
          .buffer
          .asUint8List();
    } catch (e) {
      print('Error occurred while fetching or processing image: $e');
      return null; // Return null in case of an error
    }


  }
  @override
  Future<void> close() {
    bottomNavSubscription.cancel();
    return super.close();
  }
}
