import 'dart:io';

import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';

abstract class CollectionThreeDimensionDetailState {}

class CollectionThreeDimensionDetailInitial
    extends CollectionThreeDimensionDetailState {}

class CollectionThreeDimensionDetailUpdated
    extends CollectionThreeDimensionDetailState {
  final bool isGrid;
  final List<File> selectedFiles;
  final List<OrganizationCollectionImages> organizationCollectionImages;
  CollectionThreeDimensionDetailUpdated(
      {required this.isGrid,
      required this.selectedFiles,
      required this.organizationCollectionImages});
}

class CollectionThreeDimensionDetailLoading
    extends CollectionThreeDimensionDetailState {}

class CollectionThreeDimensionDetailSuccess
    extends CollectionThreeDimensionDetailState {}

class CollectionAddPhotoThreeDimensionDetailSuccess
    extends CollectionThreeDimensionDetailState {
  //
  final AddPhotoResponse addPhotoResponse;
  CollectionAddPhotoThreeDimensionDetailSuccess(
      {required this.addPhotoResponse});
}

class CollectionThreeDimensionDetailFailure
    extends CollectionThreeDimensionDetailState {
  final Failure failure;

  CollectionThreeDimensionDetailFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
