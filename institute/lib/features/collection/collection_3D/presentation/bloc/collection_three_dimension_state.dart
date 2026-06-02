import 'dart:io';

import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_3D/data/models/Upload_three_d_response.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';

abstract class CollectionThreeDimensionState {}

class CollectionThreeDimensionInitial extends CollectionThreeDimensionState {}

class CollectionThreeDimensionUpdated extends CollectionThreeDimensionState {
  final bool isGrid;
  final List<File> selectedFiles;
  final List<OrganizationCollectionImages> organizationCollectionImages;
  CollectionThreeDimensionUpdated(
      {required this.isGrid,
      required this.selectedFiles,
      required this.organizationCollectionImages});
}

class CollectionThreeDimensionLoading extends CollectionThreeDimensionState {}

class CollectionThreeDimensionSuccess extends CollectionThreeDimensionState {}

class CollectionAddPhotoThreeDimensionSuccess
    extends CollectionThreeDimensionState {
  //
  final AddPhotoResponse addPhotoResponse;
  CollectionAddPhotoThreeDimensionSuccess({required this.addPhotoResponse});
}


class UploadThreeDimensionSuccess
    extends CollectionThreeDimensionState {

  final UploadThreeDResponse response;
  UploadThreeDimensionSuccess({required this.response});
}
class CollectionThreeDimensionFailure extends CollectionThreeDimensionState {
  final Failure failure;

  CollectionThreeDimensionFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
