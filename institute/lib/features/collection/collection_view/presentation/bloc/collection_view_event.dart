import 'dart:io';
import 'package:equatable/equatable.dart';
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

import '../../data/models/MediaItem.dart';

abstract class CollectionViewEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Add more events as needed
class CreateCollectionEvent extends CollectionViewEvent {
  CreateCollectionEvent(this.param);

  final CreateCollectionParams param;
  @override
  List<Object?> get props => [param];
}

class CreateChildCollectionEvent extends CollectionViewEvent {
  CreateChildCollectionEvent(this.param);

  final CreateCollectionParams param;
  @override
  List<Object?> get props => [param];
}

// class AddFilesEvent extends CollectionViewEvent {
//   final List<File> newFiles;
// 
//   AddFilesEvent(this.newFiles);
//   @override
//   List<Object?> get props => [newFiles];
// }

class AddFilesEvent extends CollectionViewEvent {
  final List<MediaItem> newFiles;

  AddFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class AddAttachmentFilesEvent extends CollectionViewEvent {
  final List<File> newFiles;

  AddAttachmentFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class AddThreeDUrlEvent extends CollectionViewEvent {
  final List<OrganizationCollectionImages> threeDUrls;
  AddThreeDUrlEvent(this.threeDUrls);
  @override
  List<Object?> get props => [threeDUrls];
}

class SourceSelectedEvent extends CollectionViewEvent {
  SourceSelectedEvent(this.selected);
  final SourceDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class OwnerSelectedEvent extends CollectionViewEvent {
  OwnerSelectedEvent(this.selected);
  final SourceDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class SubCollectionSelectedEvent extends CollectionViewEvent {
  SubCollectionSelectedEvent(this.selected);
  final SubCollectionListDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class LocationSelectedEvent extends CollectionViewEvent {
  LocationSelectedEvent(this.selectedLocation);
  final CollectionLocationItems selectedLocation;
  @override
  List<Object?> get props => [selectedLocation];
}

class ItemTypeSelectedEvent extends CollectionViewEvent {
  ItemTypeSelectedEvent(this.selected);
  final CollectionItemTypeListDataItem selected;
  @override
  List<Object?> get props => [selected];
}

class AcquisitionSelectedEvent extends CollectionViewEvent {
  AcquisitionSelectedEvent(this.selected);
  final CollectionAcquisitionDataItems selected;
  @override
  List<Object?> get props => [selected];
}

class DimensionsSelectedEvent extends CollectionViewEvent {
  DimensionsSelectedEvent(this.selected);
  final String selected;
  @override
  List<Object?> get props => [selected];
}
class WeightDimensionsSelectedEvent extends CollectionViewEvent {
  WeightDimensionsSelectedEvent(this.selected);
  final String selected;
  @override
  List<Object?> get props => [selected];
}
class CategorySelectedEvent extends CollectionViewEvent {
  CategorySelectedEvent(this.selected);
  final CreateCategoryData selected;
  @override
  List<Object?> get props => [selected];
}

class ConditionSelectedEvent extends CollectionViewEvent {
  ConditionSelectedEvent(this.selected);
  final ConditionListDataItem selected;
  @override
  List<Object?> get props => [selected];
}

class UpdateFilesEvent extends CollectionViewEvent {
  final List<File> newFiles;
  UpdateFilesEvent(this.newFiles);
  @override
  List<Object?> get props => [newFiles];
}

class DeleteFilesEvent extends CollectionViewEvent {
  final OrganizationCollectionImages deleteFile;
  DeleteFilesEvent(this.deleteFile);
  @override
  List<Object?> get props => [deleteFile];
}

class UpdateCollectionDataEvent extends CollectionViewEvent {
  UpdateCollectionDataEvent(this.params);
  final UpdateCollectionParams params;

  @override
  List<Object?> get props => [params];
}

class UpdateCollectionChildDataEvent extends CollectionViewEvent {
  final UpdateCollectionParams params;
  UpdateCollectionChildDataEvent(this.params);
  @override
  List<Object?> get props => [params];
}
class AddThumbnailEvent extends CollectionViewEvent {
  final AddThumbnailCollectionParams params;

  AddThumbnailEvent({required this.params});

  @override
  List<Object?> get props => [params];
}

class GetCollectionDetailEvent extends CollectionViewEvent {}

class DeleteSetOfItemsFilesEvent extends CollectionViewEvent {
  final OrganizationCollectionImages deleteFile;
  final int collectionId;
  DeleteSetOfItemsFilesEvent(this.deleteFile, {required this.collectionId});
  @override
  List<Object?> get props => [deleteFile, collectionId];
}
