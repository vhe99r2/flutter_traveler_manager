
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/featuers/car_animation/presentation/bloc/car_animation_bloc.dart';
import 'package:vector_math/vector_math.dart';
import 'dart:async';

import '../../../../core/constant/colors.dart';

class CarAnimationScreen  extends StatefulWidget {
  static const String name = "CarAnimation";
  const CarAnimationScreen ({super.key});

  @override
  State<CarAnimationScreen > createState() => _CarAnimationScreenState();
}

class _CarAnimationScreenState extends State<CarAnimationScreen> with TickerProviderStateMixin {
  final List<Marker> _markers = <Marker>[];
  final List<Marker> _markersStatic = <Marker>[Marker(
    markerId: const MarkerId("Destination"),
    position: LatLng(30.682346, 76.728008),
    anchor: const Offset(0.5, 0.5),
  ),];
  late GoogleMapController _controller;
  final _mapMarkerSC = StreamController<List<Marker>>();
  Stream<List<Marker>> get mapMarkerStream => _mapMarkerSC.stream;
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [ LatLng(30.681282, 76.728067),LatLng(30.681095, 76.728213),LatLng(30.681034, 76.728315),LatLng(30.681190, 76.728573),LatLng(30.681362, 76.728834),LatLng(30.681524, 76.728703),LatLng(30.681866, 76.728432),LatLng(30.682346, 76.728008)];

  BitmapDescriptor? carIcon; // cache car icon

  @override
  void initState() {
    super.initState();
    PolylineId id = const PolylineId("poly");
    Polyline polyline = Polyline(
        polylineId: id,
        color: kLightPrimaryColor,
        width: 5,
        points:polylineCoordinates);
    polylines[id] = polyline;
    context.read<CarAnimationBloc>().add(StartTracking());
    _loadCarIcon();
  }

  Future<void> _loadCarIcon() async {
    carIcon = BitmapDescriptor.fromBytes(
        await getBytesFromAsset('assets/icons/ic_car.png', 70));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<CarAnimationBloc, CarAnimationState>(
        listener: (context, state) {
          if(state is CarTracking) {
            if (state.previousPosition != null &&
                state.currentPosition != null &&
                carIcon != null) {
              _animateCar(
                state.previousPosition!,
                state.currentPosition!,
                carIcon!,
              );
            }
          }

        },
        builder: (context, state) {
          if (state is CarTracking && state.currentPosition == null) {
            return const Center(child: CircularProgressIndicator());
          }else if (state is CarTracking && state.currentPosition != null) {
            return GoogleMap(
              initialCameraPosition: CameraPosition(
                target: state.currentPosition ?? const LatLng(30.6811, 76.7281),
                zoom: 17.5,
              ),
              onMapCreated: (c) => _controller = c,
              markers: {...Set<Marker>.of(_markers),
                         ...Set<Marker>.of(_markersStatic),
              },
              polylines: polylines.values.toSet(),
            );
          }else{
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  void _animateCar(LatLng from, LatLng to, BitmapDescriptor carIcon) {
    final double bearing = _getBearing(from, to);

    final animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    final animation =
    Tween<double>(begin: 0, end: 1).animate(animationController);

    animation.addListener(() {
      final v = animation.value;
      final lng = v * to.longitude + (1 - v) * from.longitude;
      final lat = v * to.latitude + (1 - v) * from.latitude;
      final newPos = LatLng(lat, lng);

      _markers.clear();
      _markers.add(
        Marker(
          markerId: const MarkerId("car"),
          position: newPos,
          icon: carIcon,
          anchor: const Offset(0.5, 0.5),
          flat: true,
          rotation: bearing,
        ),
      );

      setState(() {});
      _controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: newPos, zoom: 17.5),
        ),
      );
    });

    animationController.forward();
  }

  double _getBearing(LatLng begin, LatLng end) {
    double lat = (begin.latitude - end.latitude).abs();
    double lng = (begin.longitude - end.longitude).abs();

    if (begin.latitude < end.latitude && begin.longitude < end.longitude) {
      return degrees(atan(lng / lat));
    } else if (begin.latitude >= end.latitude && begin.longitude < end.longitude) {
      return (90 - degrees(atan(lng / lat))) + 90;
    } else if (begin.latitude >= end.latitude && begin.longitude >= end.longitude) {
      return degrees(atan(lng / lat)) + 180;
    } else if (begin.latitude < end.latitude && begin.longitude >= end.longitude) {
      return (90 - degrees(atan(lng / lat))) + 270;
    }
    return -1;
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec =
    await ui.instantiateImageCodec(data.buffer.asUint8List(), targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }
}
