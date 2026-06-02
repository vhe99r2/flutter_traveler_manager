import 'dart:io';

import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';

abstract class CollectionMediaDetailState {}

class CollectionMediaDetailInitial extends CollectionMediaDetailState {}

class CollectionMediaDetailUpdated extends CollectionMediaDetailState {
  final bool isGrid;
  final List<File> selectedFiles;
  final List<OrganizationCollectionImages> organizationCollectionImages;
  CollectionMediaDetailUpdated(
      {required this.isGrid,
      required this.selectedFiles,
      required this.organizationCollectionImages});
}

class CollectionMediaDetailLoading extends CollectionMediaDetailState {}

class CollectionMediaDetailSuccess extends CollectionMediaDetailState {}

class CollectionMediaDetailDeleteSuccess extends CollectionMediaDetailState {
  final OrganizationCollectionImages deleteFile;
  CollectionMediaDetailDeleteSuccess(this.deleteFile);

  @override
  List<Object?> get props => [deleteFile];
}

class CollectionAddPhotoMediaDetailSuccess extends CollectionMediaDetailState {
  //
  final AddPhotoResponse addPhotoResponse;
  CollectionAddPhotoMediaDetailSuccess({required this.addPhotoResponse});
}

class CollectionMediaDetailFailure extends CollectionMediaDetailState {
  final Failure failure;

  CollectionMediaDetailFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
