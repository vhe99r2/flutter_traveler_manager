import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/MediaItem.dart';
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

abstract class IndividualCollectionViewState extends Equatable {
  @override
  List<Object?> get props => [];
}

class IndividualCollectionViewPopupInitial extends IndividualCollectionViewState {}

class IndividualCollectionViewPopupLoading extends IndividualCollectionViewState {}

class IndividualCollectionViewPopupSuccess extends IndividualCollectionViewState {}

class IndividualCollectionChildViewPopupSuccess extends IndividualCollectionViewState {
  final CollectionDataItems? collectionDataItems;
  IndividualCollectionChildViewPopupSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class IndividualCollectionViewPopupFailure extends IndividualCollectionViewState {
  final Failure failure;

  IndividualCollectionViewPopupFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class IndividualSelectedFilesItemState extends IndividualCollectionViewState {
  final List<MediaItem> newFiles;
  IndividualSelectedFilesItemState(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class IndividualSelectedAttachmentsFilesItemState extends IndividualCollectionViewState {
  final List<File> newFiles;
  IndividualSelectedAttachmentsFilesItemState(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class IndividualSelectedThreeDUrlItemState extends IndividualCollectionViewState {
  final List<OrganizationCollectionImages> threeDUrls;
  IndividualSelectedThreeDUrlItemState(this.threeDUrls);
  @override
  List<Object?> get props => [threeDUrls];
}

class IndividualSelectedSourceItemState extends IndividualCollectionViewState {
  final SourceDataItems selectedSource;
  IndividualSelectedSourceItemState(this.selectedSource);
  @override
  List<Object?> get props => [selectedSource];
}

class IndividualSelectedOwnerItemState extends IndividualCollectionViewState {
  final SourceDataItems selectedOwner;
  IndividualSelectedOwnerItemState(this.selectedOwner);
  @override
  List<Object?> get props => [selectedOwner];
}

class IndividualSelectedItemTypeItemState extends IndividualCollectionViewState {
  final CollectionItemTypeListDataItem selectedItemType;
  IndividualSelectedItemTypeItemState(this.selectedItemType);
  @override
  List<Object?> get props => [selectedItemType];
}

class IndividualSelectedAcquisitionItemState extends IndividualCollectionViewState {
  final CollectionAcquisitionDataItems selectedAcquisition;
  IndividualSelectedAcquisitionItemState(this.selectedAcquisition);
  @override
  List<Object?> get props => [selectedAcquisition];
}

class IndividualSelectedDimensionsState extends IndividualCollectionViewState {
  final String dimensionValue;
  IndividualSelectedDimensionsState(this.dimensionValue);
  @override
  List<Object?> get props => [dimensionValue];
}

class IndividualWeightSelectedDimensionsState extends IndividualCollectionViewState {
  final String dimensionValue;
  IndividualWeightSelectedDimensionsState(this.dimensionValue);
  @override
  List<Object?> get props => [dimensionValue];
}

class IndividualSelectedAcquisitionState extends IndividualCollectionViewState {
  final CollectionAcquisitionDataItems acquisitionValue;
  IndividualSelectedAcquisitionState(this.acquisitionValue);
  @override
  List<Object?> get props => [acquisitionValue];
}

class IndividualSelectedLocationItemState extends IndividualCollectionViewState {
  final CollectionLocationItems selectedLocation;
  IndividualSelectedLocationItemState(this.selectedLocation);
  @override
  List<Object?> get props => [selectedLocation];
}

class IndividualSelectedSubCollectionItemState extends IndividualCollectionViewState {
  final SubCollectionListDataItems selected;
  IndividualSelectedSubCollectionItemState(this.selected);
  @override
  List<Object?> get props => [selected];
}

class IndividualSelectedConditionItemState extends IndividualCollectionViewState {
  final ConditionListDataItem selected;
  IndividualSelectedConditionItemState(this.selected);
  @override
  List<Object?> get props => [selected];
}

class IndividualSelectedCategoryItemState extends IndividualCollectionViewState {
  final CreateCategoryData selected;
  IndividualSelectedCategoryItemState(this.selected);
  @override
  List<Object?> get props => [selected];
}

class IndividualCollectionUpdateDataSuccess extends IndividualCollectionViewState {
  final CollectionDataItems? collectionDataItems;
  IndividualCollectionUpdateDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class IndividualCollectionChildUpdateDataSuccess extends IndividualCollectionViewState {
  final CollectionDataItems? collectionDataItems;
  IndividualCollectionChildUpdateDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class IndividualCollectionAddPhotoDataSuccess extends IndividualCollectionViewState {
  final AddPhotoResponse addPhotoResponse;
  IndividualCollectionAddPhotoDataSuccess({required this.addPhotoResponse});
}

class IndividualCollectionDeletePhotoDataSuccess extends IndividualCollectionViewState {
  final OrganizationCollectionImages deleteFile;
  IndividualCollectionDeletePhotoDataSuccess(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}

class IndividualGetCollectionDataSuccess extends IndividualCollectionViewState {
  final CollectionDataItems collectionDataItems;
  IndividualGetCollectionDataSuccess(this.collectionDataItems);
  @override
  List<Object?> get props => [collectionDataItems];
}

class IndividualThumbnailAddSuccess extends IndividualCollectionViewState {
  @override
  List<Object?> get props => [];
}
