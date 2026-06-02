import 'dart:io';

import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/user_connection_response.dart';

import '../../data/models/connected_user/ConnectedTravelerDataItems.dart';

abstract class TravelersItemState {}

class TravelersItemInitial extends TravelersItemState {}

class TravelersItemUpdated extends TravelersItemState {
  final bool isGrid;
  final List<File> selectedFiles;

  TravelersItemUpdated({required this.isGrid, required this.selectedFiles});
}

class AddPhotoMediaSuccess extends TravelersItemState {
  //
  final AddTravelersItemResponse addPhotoResponse;
  AddPhotoMediaSuccess(
      {required this.addPhotoResponse,
      required AddTravelersItemResponse addTravelersItemResponse});
}

class TravelersItemFailure extends TravelersItemState {
  final Failure failure;

  TravelersItemFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class TravelersItemLoading extends TravelersItemState {}

class RemoveConnectionSuccess extends TravelersItemState {
  final UserConnectionData userConnectionData;
  RemoveConnectionSuccess({required this.userConnectionData});
}

class AddTravelersItemSuccess extends TravelersItemState {
  //
  final AddTravelersItemResponse addTravelersItemResponse;
  AddTravelersItemSuccess({required this.addTravelersItemResponse});
}

class GetConnectedTravelersSuccess extends TravelersItemState {
  final List<ConnectedTravelerDataItems> connectedTravelersItemResponse;
  GetConnectedTravelersSuccess({required this.connectedTravelersItemResponse});
}

class MediaFailure extends TravelersItemState {
  final Failure failure;

  MediaFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class GetConnectedTravelerFailure extends TravelersItemState {
  final Failure failure;

  GetConnectedTravelerFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
