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
import 'package:tmo/featuers/explore/domain/use_cases/get_near_by_sites_use_case.dart';
import 'package:tmo/featuers/explore/presentation/widgets/widget_to_map_icon.dart';
import '../../../../../core/constant/images.dart';
import '../../../../../core/error/failures.dart';
import '../../../explore/data/models/near_by_location_response.dart';
import '../../../explore/data/models/tmo_site_near_by_items.dart';
import '../../../explore/domain/use_cases/get_current_location_use_case.dart';
import '../../../explore/domain/use_cases/get_shortes_path_use_case.dart';
import '../../../sitePreview/data/models/SiteDetailData.dart';
import '../../../sitePreview/domain/use_cases/site_preview_usecase.dart';
import '../../domain/usecase/get_Site_preview_by_id_usecase.dart';

part 'site_map_preview_event.dart';
part 'site_map_preview_state.dart';

class SiteMapPreviewBloc
    extends Bloc<SiteMapPreviewEvent, SiteMapPreviewState> {
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final GetSitePreviewUseCase _getSitePreviewUseCase;
  final SitePreviewUseCase _sitePreviewUseCase;
  TmoSiteNearByItems? selectedItem;
    String? tmoSiteId;

  SiteMapPreviewBloc(
      this._getCurrentLocationUseCase, this._sitePreviewUseCase, this._getSitePreviewUseCase)
      : super(SiteMapPreviewInitial()) {
    on<FetchCurrentLocationEvent>(_onGetCurrentLocation);
    on<AddMarkerBoundEvent>(_onAddMarkers);
    on<AddMarkerTapEvent>(_onAddTabMarkers);
    on<GetShortestRouteEvent>(_onGetShortestRoute);
     on<LoadSiteFromDeepLinkEvent>(_onLoadSiteFromDeepLink);

  }
  Future<void> _onLoadSiteFromDeepLink(
      LoadSiteFromDeepLinkEvent event,
      Emitter<SiteMapPreviewState> emit
      ) async {
    emit(LoadingState());
    try {
      final cleanedSiteId = event.siteId.trim().replaceAll(RegExp(r'[^\d]'), '');
      final cleanedTicketId = event.ticketId.trim().replaceAll(RegExp(r'[^\d]'), '');
      final siteId = int.tryParse(cleanedSiteId) ?? 0;
      final ticketId = int.tryParse(cleanedTicketId) ?? 0;
      if (siteId <= 0) {
        emit(DataFetchFail(ExceptionFailure('Invalid site ID')));
        return;
      }
      final result = await _getSitePreviewUseCase(siteId);
      result.fold(
            (failure){
              print('Failed to load site: $failure');
              emit(DataFetchFail(failure));
              },
            (response) {
              print('Received response with ${response.data.items?.length} items');

          if (response.data.items!.isNotEmpty) {
            final siteData = response.data.items?.first;
            print("Converted SitePreviewData:");
            emit(SitePreviewLoadedState(response.data.items!.first));
          } else {
            print("No items found in response");
            emit(DataFetchFail(ExceptionFailure('No site data found')));
          }
        },
      );
    } catch (e) {
      emit(DataFetchFail(ExceptionFailure(e.toString())));
    }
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
      south = min(south!, latlng.latitude!);
      north = max(north!, latlng.latitude!);
      west = min(west!, latlng.longitude!);
      east = max(east!, latlng.longitude!);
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




