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
import 'package:tmo_institution/features/explore/presentation/widgets/widget_to_map_icon.dart';
import '../../../../../core/constant/images.dart';
import '../../../../../core/error/failures.dart';
import '../../../../explore/data/models/near_by_location_response.dart';
import '../../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../../explore/domain/use_cases/get_near_by_sites_use_case.dart';
import '../../../site_item/data/models/TmoSiteDataItems.dart';

part 'site_map_preview_event.dart';
part 'site_map_preview_state.dart';

class SiteMapPreviewBloc
    extends Bloc<SiteMapPreviewEvent, SiteMapPreviewState> {
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetShortesPathUseCase _getShortesPathUseCase;
  TmoSiteDataItems? selectedItem;
  SiteMapPreviewBloc(
      this._getCurrentLocationUseCase, this._getShortesPathUseCase)
      : super(SiteMapPreviewInitial()) {
    on<FetchCurrentLocationEvent>(_onGetCurrentLocation);
    on<AddMarkerBoundEvent>(_onAddMarkers);
    on<AddMarkerTapEvent>(_onAddTabMarkers);
    on<GetShortestRouteEvent>(_onGetShortestRoute);
  }

  void _onGetCurrentLocation(FetchCurrentLocationEvent event,
      Emitter<SiteMapPreviewState> emit) async {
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

  void _onAddTabMarkers(
      AddMarkerTapEvent event, Emitter<SiteMapPreviewState> emit) {
    emit(LoadingState());
    emit(OnAddTapMarker(event.marker));
  }

  Future<void> _onGetShortestRoute(
      GetShortestRouteEvent event, Emitter<SiteMapPreviewState> emit) async {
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
      AddMarkerBoundEvent event, Emitter<SiteMapPreviewState> emit) async {
    var firstLatLng = event.currentLatLng;
    var south = firstLatLng.latitude,
        north = firstLatLng.latitude,
        west = firstLatLng.longitude,
        east = firstLatLng.longitude;

    for (var i = 0; i < event.markerLatLng.length; i++) {
      var latlng = event.markerLatLng[i];
      south = min(south, latlng.latitude);
      north = max(north, latlng.latitude);
      west = min(west, latlng.longitude);
      east = max(east, latlng.longitude);
    }
    emit(AddMarkerLatLngBoundState(LatLngBounds(
        southwest: LatLng(south, west), northeast: LatLng(north, east))));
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
}
