import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../data/models/collectionDetail/Collection_detail_response.dart';
import '../../../collection_item/data/models/OrganizationCollectionDocuments.dart';
import '../../../collection_item/data/models/OrganizationCollectionImages.dart';

class UpdateCollectionViewUsecase implements UseCase<CollectionDetailResponse, UpdateCollectionParams> {
  final CollectionViewRepository repository;
  UpdateCollectionViewUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionDetailResponse>> call(UpdateCollectionParams params) {
    return repository.onUpdate(params);
  }
}

class UpdateCollectionChildViewUsecase implements UseCase<CollectionDetailResponse, UpdateCollectionParams> {
  final CollectionViewRepository repository;
  UpdateCollectionChildViewUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionDetailResponse>> call(
      UpdateCollectionParams params) {
    return repository.onChildUpdate(params);
  }
}

class UpdateCollectionParams {
  int? childCollectionId;
  int? organizationCollectionId;
  final int id;
  final String name;
  final int? organizationCollectionCategoryId;
  final int? organizationSubcollectionId;
  final String collectionNote;
  final String collectionDate;
  final String identifier;
  final String description;
  final int? conditionId;
  final int? organizationLocationId;
  final String itemSource;
  final String object3dFileLink;
  final String barcodeLink;
  final int? ownerId;
  final num? collectionHeight;
  final num? collectionLength;
  final num? collectionWidth;
  final String collectionHeightDimension;
  final String collectionLengthDimension;
  final String collectionWidthDimension;
  final String collectionDetailNotes;
  final String dimensionNotes;
  final String itemCreator;
  final String itemTitle;
  final String itemDateCreated;
  final String itemPlaceOfOrigin;
  final String itemWeight;
  final String? weightUnit;
  final String itemMaterials;
  final String itemDetailNotes;
  final int? itemTypeId;
  final int? parentCollectionId;
  final int? sourceOrganizationId;
  final List<OrganizationCollectionImages> imageDeletedFiles;
  final List<OrganizationCollectionDocuments> docDeletedFiles;
  final List<File> files;
  final String acquisitionId;
  final String? itemStatusId;
  final num? moveTo;
  final bool? isVideo;

  UpdateCollectionParams({
    this.childCollectionId,
    this.organizationCollectionId,
    required this.id,
    required this.name,
    required this.organizationCollectionCategoryId,
    required this.organizationSubcollectionId,
    required this.collectionNote,
    required this.collectionDate,
    required this.identifier,
    required this.description,
    required this.conditionId,
    required this.organizationLocationId,
    required this.itemSource,
    required this.object3dFileLink,
    required this.barcodeLink,
    required this.ownerId,
    required this.collectionHeight,
    required this.collectionLength,
    required this.collectionWidth,
    required this.collectionHeightDimension,
    required this.collectionWidthDimension,
    required this.collectionLengthDimension,
    required this.collectionDetailNotes,
    required this.dimensionNotes,
    required this.itemCreator,
    required this.itemTitle,
    required this.itemDateCreated,
    required this.itemPlaceOfOrigin,
    required this.itemWeight,
    required this.weightUnit,
    required this.itemMaterials,
    required this.itemDetailNotes,
    required this.itemTypeId,
    required this.parentCollectionId,
    required this.sourceOrganizationId,
    required this.imageDeletedFiles,
    required this.docDeletedFiles,
    required this.files,
    required this.acquisitionId,
    required this.itemStatusId,
    required this.moveTo,
    required this.isVideo,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};

    void addIfNotNull(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }
    }

    addIfNotNull('child_collection_id', childCollectionId);
    addIfNotNull('organization_collection_id', organizationCollectionId);
    addIfNotNull('name', name);
    addIfNotNull('organization_collection_category_id', organizationCollectionCategoryId);
    addIfNotNull('organization_subcollection_id', organizationSubcollectionId);
    addIfNotNull('collection_notes', collectionNote);
    addIfNotNull('collection_date', collectionDate);
    addIfNotNull('identifier', identifier);
    addIfNotNull('description', description);
    addIfNotNull('condition_id', conditionId);
    addIfNotNull('organization_location_id', organizationLocationId);
    addIfNotNull('owner_id', ownerId);
    addIfNotNull('object_3d_file_link', object3dFileLink);
    addIfNotNull('barcode_link_id', barcodeLink);
    addIfNotNull('collection_height', collectionHeight);
    addIfNotNull('collection_length', collectionLength);
    addIfNotNull('collection_width', collectionWidth);
    addIfNotNull('collection_detail_notes', collectionDetailNotes);
    addIfNotNull('collection_height_dimension', collectionHeightDimension);
    addIfNotNull('collection_length_dimension', collectionLengthDimension);
    addIfNotNull('collection_width_dimension', collectionWidthDimension);
    addIfNotNull('dimension_notes', dimensionNotes);
    addIfNotNull('item_creator', itemCreator);
    addIfNotNull('item_title', itemTitle);
    addIfNotNull('item_date_created', itemDateCreated);
    addIfNotNull('item_place_of_origin', itemPlaceOfOrigin);
    addIfNotNull('item_weight', itemWeight);
    addIfNotNull('weight_unit', weightUnit);
    addIfNotNull('item_materials', itemMaterials);
    addIfNotNull('item_notes', itemDetailNotes);
    addIfNotNull('item_type_id', itemTypeId);
    addIfNotNull('source_organization_id', sourceOrganizationId);
    addIfNotNull('acquisition_id', acquisitionId);
    data['item_status_id'] = itemStatusId;
    data['move_to'] = moveTo;
    data['is_video'] = isVideo;

    return data;
  }

  Future<FormData> toFormData() async {
    List<MultipartFile> imageMultipartFiles = [];
    for (File image in files) {
      print("file path-->>${image.path}");
      String fileName = image.path.split('/').last;
      String? mimeType = lookupMimeType(image.path);
      MediaType? mediaType;

      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        if (mimeParts.length == 2) {
          mediaType = MediaType(mimeParts[0], mimeParts[1]=="quicktime"?"MOV":mimeParts[1]);
        }
      }
      imageMultipartFiles.add(
        await MultipartFile.fromFile(image.path,
            filename: fileName, contentType: mediaType),
      );
    }

    String imageDeletedId = "";
    for (var imageDeleteData in imageDeletedFiles) {
      if (imageDeleteData.id != null &&
          imageDeleteData.id.toString().isNotEmpty) {
        if (imageDeletedId.isEmpty) {
          imageDeletedId += imageDeleteData.id.toString();
        } else {
          imageDeletedId += ", ${imageDeleteData.id}";
        }
      }
    }
    print("image deleted id-->>$imageDeletedId");

    String docDeletedId = "";
    for (var imageDeleteData in docDeletedFiles) {
      if (imageDeleteData.id != null &&
          imageDeleteData.id.toString().isNotEmpty) {
        if (docDeletedId.isEmpty) {
          docDeletedId += imageDeleteData.id.toString();
        } else {
          docDeletedId += ", ${imageDeleteData.id}";
        }
      }
    }

    Map<String, dynamic> data = {};

    void addToData(String key, dynamic value) {
      if (value != null) {
        data[key] = value;
      }

    }

    addToData('child_collection_id', childCollectionId);
    addToData('organization_collection_id', organizationCollectionId);
    addToData('files', imageMultipartFiles);
    addToData('name', name);
    addToData('organization_collection_category_id',
        organizationCollectionCategoryId);
    addToData('organization_subcollection_id', organizationSubcollectionId);
    addToData('collection_notes', collectionNote);
    addToData('collection_date', collectionDate);
    addToData('identifier', identifier);
    addToData('acquisition_id', acquisitionId);
    addToData('description', description);
    addToData('condition_id', conditionId);
    addToData('object_3d_file_link', object3dFileLink ?? "");
    if(barcodeLink.isNotEmpty){
      addToData('barcode_link_id', barcodeLink);
    }
    addToData('organization_location_id', organizationLocationId);
    addToData('owner_id', ownerId);
    addToData('collection_height', collectionHeight.toString());
    addToData('collection_length', collectionLength.toString());
    addToData('collection_width', collectionWidth.toString());
    addToData('collection_detail_notes', collectionDetailNotes);
    addToData('collection_height_dimension', collectionHeightDimension);
    addToData('collection_length_dimension', collectionLengthDimension);
    addToData('collection_width_dimension', collectionWidthDimension);
    addToData('item_type_id', itemTypeId);
    addToData('dimension_notes', dimensionNotes);
    addToData('item_creator', itemCreator);
    addToData('item_title', itemTitle);
    addToData('item_date_created', itemDateCreated);
    addToData('item_place_of_origin', itemPlaceOfOrigin);
    addToData('item_weight', itemWeight);
    addToData('weight_unit', weightUnit);
    addToData('item_materials', itemMaterials);
    addToData('item_notes', itemDetailNotes);
    addToData('source_organization_id', sourceOrganizationId);
    data['item_status_id'] = itemStatusId;
    data['move_to'] = moveTo;
    data['is_video'] = isVideo;
    return FormData.fromMap(data);
  }
}