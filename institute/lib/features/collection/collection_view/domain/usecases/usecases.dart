import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../data/models/collectionDetail/Collection_detail_response.dart';

class CollectionViewUsecase
    implements UseCase<SignupResponse, CreateCollectionParams> {
  final CollectionViewRepository repository;
  CollectionViewUsecase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(CreateCollectionParams params) {
    return repository.onSubmit(params);
  }
}

class CollectionChildViewUsecase implements UseCase<CollectionDetailResponse, CreateCollectionParams> {
  final CollectionViewRepository repository;
  CollectionChildViewUsecase(this.repository);

  @override
  Future<Either<Failure, CollectionDetailResponse>> call(
      CreateCollectionParams params) {
    return repository.onChildCreate(params);
  }
}

class CreateCollectionParams {
  int? organizationCollectionId;
  final String name;
  final int organizationCollectionCategoryId;
  final int organizationSubcollectionId;
  final String collectionNote;
  final String collectionDate;
  final String identifier;
  final String description;
  final String conditionId;
  final int organizationLocationId;
  final String notes;
  final String itemSource;
  final String object3dFileLink;
  final String barcodeLink;
  final String ownerId;
  final String acquisitionId;
  final String collectionHeight;
  final String collectionLength;
  final String collectionWidth;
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
  final String itemTypeId;
  final String parentCollectionId;
  final String sourceOrganizationId;
  final String? itemStatusId;
  final String? moveTo;
  final List<File> files;
  final bool? isVideo;

  CreateCollectionParams({
    this.organizationCollectionId,
    required this.name,
    required this.organizationCollectionCategoryId,
    required this.organizationSubcollectionId,
    required this.collectionNote,
    required this.collectionDate,
    required this.identifier,
    required this.description,
    required this.conditionId,
    required this.organizationLocationId,
    required this.notes,
    required this.itemSource,
    required this.object3dFileLink,
    required this.barcodeLink,
    required this.acquisitionId,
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
    required this.itemStatusId,
    required this.moveTo,
    required this.files,
    required this.isVideo,
  });

  Future<Map<String, dynamic>> toJson() async {
    final Map<String, dynamic> json = {
      'organization_collection_id': organizationCollectionId,
      'name': name,
      'organization_collection_category_id': organizationCollectionCategoryId,
      'organization_subcollection_id': organizationSubcollectionId,
      'collection_notes': collectionNote,
      'collection_date': collectionDate,
      'identifier': identifier,
      'description': description,
      'condition_id': conditionId,
      'organization_location_id': organizationLocationId,
      'notes': notes,
      'owner_id': ownerId,
      'acquisition_id': acquisitionId,
      'object_3d_file_link': object3dFileLink ?? "",
      'barcode_link_id': barcodeLink ?? "",
      'collection_height': collectionHeight,
      'collection_length': collectionLength,
      'collection_width': collectionWidth,
      'collection_detail_notes': collectionDetailNotes,
      'collection_height_dimension': collectionHeightDimension,
      'collection_length_dimension': collectionLengthDimension,
      'collection_width_dimension': collectionWidthDimension,
      'dimension_notes': dimensionNotes,
      'item_creator': itemCreator,
      'item_title': itemTitle,
      'item_date_created': itemDateCreated,
      'item_place_of_origin': itemPlaceOfOrigin,
      'item_weight': itemWeight,
      'weight_unit': weightUnit,
      'item_materials': itemMaterials,
      'item_notes': itemDetailNotes,
      'item_type_id': itemTypeId,
      'parent_collection_id': parentCollectionId,
      'source_organization_id': sourceOrganizationId,
      'item_source': itemSource,
      "item_status_id": itemStatusId,
      "move_to": moveTo,
      "is_video": isVideo,
    };

    // Handling files: convert files to MultipartFile and add to the form data
    if (files.isNotEmpty) {
      json['files'] = await Future.wait(files.map((file) async {
        String fileName = file.path.split('/').last;
        return await MultipartFile.fromFile(file.path, filename: fileName);
      }));
    }

    return json;
  }

  Future<FormData> toFormData() async {
    print("is_vedio---->${isVideo}");
    List<MultipartFile> imageMultipartFiles = [];
    for (File image in files) {
      String fileName = image.path.split('/').last;
      print(fileName);
      String? mimeType = lookupMimeType(image.path);
      MediaType? mediaType;

      // If MIME type is found, convert it to MediaType
      if (mimeType != null) {
        final mimeParts = mimeType.split('/');
        print("mimeParts---->${mimeParts}");
        if (mimeParts.length == 2) {
          mediaType = MediaType(
              mimeParts[0], mimeParts[1]=="quicktime"?"MOV":mimeParts[1]); // e.g., MediaType('image', 'jpeg')
        }
      }
      imageMultipartFiles.add(
        await MultipartFile.fromFile(image.path,
            filename: fileName, contentType: mediaType),
      );
    }

    return FormData.fromMap({
      'organization_collection_id': organizationCollectionId,
      'files': imageMultipartFiles, // List of files for multi-image upload
      'name': name,
      'organization_collection_category_id': organizationCollectionCategoryId,
      'organization_subcollection_id': organizationSubcollectionId,
      'collection_notes': collectionNote,
      'collection_date': collectionDate,
      'identifier': identifier,
      'description': description,
      'condition_id': conditionId,
      'object_3d_file_link': object3dFileLink ?? "",
      'barcode_link_id': barcodeLink,
      'organization_location_id': organizationLocationId,
      'acquisition_id': acquisitionId,
      'owner_id': ownerId,
      'collection_height': collectionHeight,
      'collection_length': collectionLength,
      'collection_width': collectionWidth,
      'collection_detail_notes': collectionDetailNotes,
      'collection_height_dimension': collectionHeightDimension,
      'collection_length_dimension': collectionLengthDimension,
      'collection_width_dimension': collectionWidthDimension,
      'dimension_notes': dimensionNotes,
      'item_creator': itemCreator,
      'item_title': itemTitle,
      'item_date_created': itemDateCreated,
      'item_place_of_origin': itemPlaceOfOrigin,
      'item_weight': itemWeight,
      'weight_unit' : weightUnit,
      'item_materials': itemMaterials,
      'item_notes': itemDetailNotes,
      'item_type_id': itemTypeId,
      'parent_collection_id': parentCollectionId,
      'source_organization_id': sourceOrganizationId,
      'item_status_id': itemStatusId,
      'move_to': moveTo,
      'is_video': isVideo,
      // 'item_source': itemSource, // Other additional data (if any)
    });
  }
}
