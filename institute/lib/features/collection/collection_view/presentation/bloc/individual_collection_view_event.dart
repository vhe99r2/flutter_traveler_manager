import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/MediaItem.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';

import '../../../collection_category/data/models/createCategory/CreateCategoryData.dart';
import '../../../collection_condition/data/models/ConditionListDataItem.dart';
import '../../../collection_location/data/models/CollectionLocationItems.dart';
import '../../../collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import '../../domain/usecases/upload_thumbnail_usecase.dart';

abstract class IndividualCollectionViewEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class IndividualCreateCollectionEvent extends IndividualCollectionViewEvent {
  IndividualCreateCollectionEvent(this.param);

  final CreateCollectionParams param;
  @override
  List<Object?> get props => [param];
}

class IndividualCreateChildCollectionEvent extends IndividualCollectionViewEvent {
  IndividualCreateChildCollectionEvent(this.param);

  final CreateCollectionParams param;
  @override
  List<Object?> get props => [param];
}

class IndividualAddFilesEvent extends IndividualCollectionViewEvent {
  final List<MediaItem> newFiles;

  IndividualAddFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class IndividualAddAttachmentFilesEvent extends IndividualCollectionViewEvent {
  final List<File> newFiles;

  IndividualAddAttachmentFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class IndividualAddThreeDUrlEvent extends IndividualCollectionViewEvent {
  final List<OrganizationCollectionImages> threeDUrls;
  IndividualAddThreeDUrlEvent(this.threeDUrls);
  @override
  List<Object?> get props => [threeDUrls];
}

class IndividualSourceSelectedEvent extends IndividualCollectionViewEvent {
  IndividualSourceSelectedEvent(this.selected);
  final SourceDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualOwnerSelectedEvent extends IndividualCollectionViewEvent {
  IndividualOwnerSelectedEvent(this.selected);
  final SourceDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualSubCollectionSelectedEvent extends IndividualCollectionViewEvent {
  IndividualSubCollectionSelectedEvent(this.selected);
  final SubCollectionListDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualLocationSelectedEvent extends IndividualCollectionViewEvent {
  IndividualLocationSelectedEvent(this.selectedLocation);
  final CollectionLocationItems selectedLocation;
  @override
  List<Object?> get props => [selectedLocation];
}

class IndividualItemTypeSelectedEvent extends IndividualCollectionViewEvent {
  IndividualItemTypeSelectedEvent(this.selected);
  final CollectionItemTypeListDataItem selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualAcquisitionSelectedEvent extends IndividualCollectionViewEvent {
  IndividualAcquisitionSelectedEvent(this.selected);
  final CollectionAcquisitionDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualDimensionsSelectedEvent extends IndividualCollectionViewEvent {
  IndividualDimensionsSelectedEvent(this.selected);
  final String selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualWeightDimensionsSelectedEvent extends IndividualCollectionViewEvent {
  IndividualWeightDimensionsSelectedEvent(this.selected);
  final String selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualCategorySelectedEvent extends IndividualCollectionViewEvent {
  IndividualCategorySelectedEvent(this.selected);
  final CreateCategoryData selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualConditionSelectedEvent extends IndividualCollectionViewEvent {
  IndividualConditionSelectedEvent(this.selected);
  final ConditionListDataItem selected;
  @override
  List<Object?> get props => [selected];
}

class IndividualUpdateFilesEvent extends IndividualCollectionViewEvent {
  final List<File> newFiles;
  IndividualUpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class IndividualDeleteFilesEvent extends IndividualCollectionViewEvent {
  final OrganizationCollectionImages deleteFile;
  IndividualDeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}

class IndividualUpdateCollectionDataEvent extends IndividualCollectionViewEvent {
  IndividualUpdateCollectionDataEvent(this.params);
  final UpdateCollectionParams params;

  @override
  List<Object?> get props => [params];
}

class IndividualUpdateCollectionChildDataEvent extends IndividualCollectionViewEvent {
  final UpdateCollectionParams params;
  IndividualUpdateCollectionChildDataEvent(this.params);
  @override
  List<Object?> get props => [params];
}

class IndividualAddThumbnailEvent extends IndividualCollectionViewEvent {
  final AddThumbnailCollectionParams params;

  IndividualAddThumbnailEvent({required this.params});

  @override
  List<Object?> get props => [params];
}

class IndividualGetCollectionDetailEvent extends IndividualCollectionViewEvent {}
