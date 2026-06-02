import 'dart:io';

import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/models/checkProgress/CheckTaksProgressResponse.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

import '../../data/models/CreateThreeDImage/UploadImageForThreeDResponse.dart';

abstract class CollectionCreateThreeDimensionState {}

class CollectionCreateThreeDimensionInitial
    extends CollectionCreateThreeDimensionState {}

class CollectionCreateThreeDimensionUpdated
    extends CollectionCreateThreeDimensionState {
  final bool isGrid;
  final List<File> selectedFiles;
  final List<OrganizationCollectionImages> organizationCollectionImages;
  CollectionCreateThreeDimensionUpdated(
      {required this.isGrid,
      required this.selectedFiles,
      required this.organizationCollectionImages});
}

class CollectionCreateThreeDimensionLoading
    extends CollectionCreateThreeDimensionState {}

class CollectionCreateThreeDimensionSuccess
    extends CollectionCreateThreeDimensionState {}

class CollectionAddPhotoCreateThreeDimensionSuccess
    extends CollectionCreateThreeDimensionState {
  //
  final UploadImageForThreeDResponse addPhotoResponse;
  CollectionAddPhotoCreateThreeDimensionSuccess(
      {required this.addPhotoResponse});
}

class TaskStatusSuccessResponse extends CollectionCreateThreeDimensionState {
  final CheckTaskProgressResponse response;
  TaskStatusSuccessResponse({required this.response});
}

class CollectionCreateThreeDimensionFailure
    extends CollectionCreateThreeDimensionState {
  final Failure failure;

  CollectionCreateThreeDimensionFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
