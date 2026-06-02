import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_my_travels/data/models/connection_response.dart';
import 'package:tmo/featuers/home_my_travels/data/models/home_my_travels_response.dart';

import '../../data/models/home_my_travels_items.dart';

abstract class HomeMyTravelsState {}

class HomeMyTravelsInitial extends HomeMyTravelsState {}

class HomeMyTravelsUpdated extends HomeMyTravelsState {
  final bool isGrid;
  final List<File> selectedFiles;

  HomeMyTravelsUpdated({required this.isGrid, required this.selectedFiles});
}

class HomeMyTravelsFailure extends HomeMyTravelsState {
  final Failure failure;

  HomeMyTravelsFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class HomeMyTravelsLoading extends HomeMyTravelsState {}

class ActionHomeMyTravelsSuccess extends HomeMyTravelsState {
  final HomeMyTravelsData? homeMyTravelsResponse;
  ActionHomeMyTravelsSuccess({required this.homeMyTravelsResponse});
}

class GetHomeMyTravelsSuccess extends HomeMyTravelsState {
  //
  final GetHomeMyTravelsResponse getHomeMyTravelsResponse;
  GetHomeMyTravelsSuccess({required this.getHomeMyTravelsResponse});
}

class FetchCurrentLocationMyTravelsState extends HomeMyTravelsState {
  final Position currentPosition;
  FetchCurrentLocationMyTravelsState(this.currentPosition);
}


class UpdateSliderChangeState extends HomeMyTravelsState {
  final double value;
  UpdateSliderChangeState(this.value);
}

class MediaFailure extends HomeMyTravelsState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class UpdateSelectedItemState extends HomeMyTravelsState {
  final HomeMyTravelsItems selectedItem;

  UpdateSelectedItemState(this.selectedItem);
}
class AddMarkerListMyTravelState extends HomeMyTravelsState {
  final List<Marker> markerList;
  AddMarkerListMyTravelState(this.markerList);
  @override
  List<Object> get props => [markerList];
}
