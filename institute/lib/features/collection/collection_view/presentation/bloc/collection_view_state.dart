import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import '../../../collection_category/data/models/createCategory/CreateCategoryData.dart';
import '../../../collection_condition/data/models/ConditionListDataItem.dart';
import '../../../collection_item/data/models/CollectionDataItems.dart';
import '../../../collection_location/data/models/CollectionLocationItems.dart';
import '../../../collection_sub_collection/data/models/SubCollectionListDataItems.dart';

import '../../data/models/MediaItem.dart';

abstract class CollectionViewState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CollectionViewPopupInitial extends CollectionViewState {}

class CollectionViewPopupLoading extends CollectionViewState {}

class CollectionViewPopupSuccess extends CollectionViewState {
  // final CollectionDataItems? collectionDataItems;
  // CollectionViewPopupSuccess(this.collectionDataItems);
  // @override
  // List<Object?> get props => [collectionDataItems];
}

class CollectionChildViewPopupSuccess extends CollectionViewState {
  final CollectionDataItems? collectionDataItems;
  CollectionChildViewPopupSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class CollectionViewPopupFailure extends CollectionViewState {
  final Failure failure;

  CollectionViewPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

// class SelectedFilesItemState extends CollectionViewState {
//   final List<File> newFiles;
//   SelectedFilesItemState(this.newFiles);
//   @override
//   List<Object?> get props => [newFiles];
// }

class SelectedFilesItemState extends CollectionViewState {
  final List<MediaItem> newFiles;
  SelectedFilesItemState(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class SelectedAttachmentsFilesItemState extends CollectionViewState {
  final List<File> newFiles;
  SelectedAttachmentsFilesItemState(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class SelectedThreeDUrlItemState extends CollectionViewState {
  final List<OrganizationCollectionImages> threeDUrls;
  SelectedThreeDUrlItemState(this.threeDUrls);
  @override
  List<Object?> get props => [threeDUrls];
}

class SelectedSourceItemState extends CollectionViewState {
  final SourceDataItems selectedSource;
  SelectedSourceItemState(this.selectedSource);
  @override
  List<Object?> get props => [selectedSource];
}

class SelectedOwnerItemState extends CollectionViewState {
  final SourceDataItems selectedOwner;
  SelectedOwnerItemState(this.selectedOwner);
  @override
  List<Object?> get props => [selectedOwner];
}

class SelectedItemTypeItemState extends CollectionViewState {
  final CollectionItemTypeListDataItem selectedItemType;
  SelectedItemTypeItemState(this.selectedItemType);
  @override
  List<Object?> get props => [selectedItemType];
}

class SelectedAcquisitionItemState extends CollectionViewState {
  final CollectionAcquisitionDataItems selectedAcquisition;
  SelectedAcquisitionItemState(this.selectedAcquisition);
  @override
  List<Object?> get props => [selectedAcquisition];
}

class SelectedDimensionsState extends CollectionViewState {
  final String dimensionValue;
  SelectedDimensionsState(this.dimensionValue);
  @override
  List<Object?> get props => [dimensionValue];
}
class WeightSelectedDimensionsState extends CollectionViewState {
  final String dimensionValue;
  WeightSelectedDimensionsState(this.dimensionValue);
  @override
  List<Object?> get props => [dimensionValue];
}
class SelectedAcquisitionState extends CollectionViewState {
  final CollectionAcquisitionDataItems acquisitionValue;
  SelectedAcquisitionState(this.acquisitionValue);
  @override
  List<Object?> get props => [acquisitionValue];
}

class SelectedLocationItemState extends CollectionViewState {
  final CollectionLocationItems selectedLocation;
  SelectedLocationItemState(this.selectedLocation);
  @override
  List<Object?> get props => [selectedLocation];
}

class SelectedSubCollectionItemState extends CollectionViewState {
  final SubCollectionListDataItems selected;
  SelectedSubCollectionItemState(this.selected);
  @override
  List<Object?> get props => [selected];
}

class SelectedConditionItemState extends CollectionViewState {
  final ConditionListDataItem selected;
  SelectedConditionItemState(this.selected);
  @override
  List<Object?> get props => [selected];
}

class SelectedCategoryItemState extends CollectionViewState {
  final CreateCategoryData selected;
  SelectedCategoryItemState(this.selected);
  @override
  List<Object?> get props => [selected];
}

class CollectionUpdateDataSuccess extends CollectionViewState {

  final CollectionDataItems? collectionDataItems;
  CollectionUpdateDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class CollectionChildUpdateDataSuccess extends CollectionViewState {
  final CollectionDataItems? collectionDataItems;
  CollectionChildUpdateDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class CollectionAddPhotoDataSuccess extends CollectionViewState {
  final AddPhotoResponse addPhotoResponse;
  CollectionAddPhotoDataSuccess({required this.addPhotoResponse});
}

class CollectionDeletePhotoDataSuccess extends CollectionViewState {
  final OrganizationCollectionImages deleteFile;
  CollectionDeletePhotoDataSuccess(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}

class GetCollectionDataSuccess extends CollectionViewState {
  final CollectionDataItems collectionDataItems;
  GetCollectionDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}
class ThumbnailAddSuccess extends CollectionViewState {
  @override
  List<Object?> get props => [];
}

class CollectionDeleteSetOfItemsPhotoDataSuccess extends CollectionViewState {
  final OrganizationCollectionImages deleteFile;
  CollectionDeleteSetOfItemsPhotoDataSuccess(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}