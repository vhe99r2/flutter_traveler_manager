import 'dart:io';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/action_home_my_travels_usercases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';

import '../../data/models/home_my_travels_items.dart';

abstract class HomeMyTravelsEvent {}

class AddFileEvent extends HomeMyTravelsEvent {
  final File newFile;

  AddFileEvent(this.newFile);
}

class RemoveFileEvent extends HomeMyTravelsEvent {
  final File newFile;

  RemoveFileEvent(this.newFile);
}

class ToggleViewEvent extends HomeMyTravelsEvent {}

class GetHomeMyTravelsEvent extends HomeMyTravelsEvent {
  final GetHomeMyTravelsParams invitationsParams;
  GetHomeMyTravelsEvent(this.invitationsParams);
  @override
  List<Object?> get props => [invitationsParams];
}

class ActionEvent extends HomeMyTravelsEvent {
  final ActionHomeMyTravelsParams actionEvent;
  ActionEvent(this.actionEvent);
  @override
  List<Object?> get props => [actionEvent];
}

class UpdateSliderChangeEvent extends HomeMyTravelsEvent {
  final double value;
  UpdateSliderChangeEvent(this.value);

}

class UpdateSelectedItemEvent extends HomeMyTravelsEvent {
  final HomeMyTravelsItems selectedItem;

  UpdateSelectedItemEvent(this.selectedItem);
}

class AddMarkerListMyTravelEvent extends HomeMyTravelsEvent {
  final List<Marker> markerList;
  AddMarkerListMyTravelEvent(this.markerList);
}

class FetchCurrentLocationMyTravelsEvent extends HomeMyTravelsEvent {

}
