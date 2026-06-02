import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CreateBarcodeData.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/newData/OrganizationCollectionDocuments.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';

import '../../../source/collelction_source/data/models/SourceDataItems.dart';
import '../../../collection_category/data/models/createCategory/CreateCategoryData.dart';
import '../../../collection_condition/data/models/ConditionListDataItem.dart';
import '../../../collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import '../../../collection_location/data/models/CollectionLocationItems.dart';
import '../../../collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'OrganizationDetail.dart';
import 'OrganizationCollectionImages.dart';

class CollectionDataItems {
  CollectionDataItems(
      {int? id,
        int? organizationCollectionId,
        String? name,
        bool? status,
        String? collectionDate,
        String? description,
        SourceDataItems? owner,
        CollectionItemTypeListDataItem? itemType,
        String? identifier,
        String? collectionNotes,
        String? dimensionNotes,
        num? collectionHeight,
        num? collectionLength,
        num? collectionWidth,
        String? collectionHeightDimension,
        String? collectionLengthDimension,
        num? conditionId,
        String? collectionWidthDimension,
        String? collectionDetailNotes,
        String? itemCreator,
        String? itemTitle,
        String? itemDateCreated,
        String? itemPlaceOfOrigin,
        String? itemWeight,
        String? itemMaterials,
        String? itemDetailNotes,
        String? weightUnit,
        CollectionLocationItems? organizationLocation,
        CreateBarcodeData? organizationCollectionBarcodes,
        SubCollectionListDataItems? organizationSubcollection,
        CreateCategoryData? organizationCollectionCategory,
        OrganizationDetail? organizationDetail,
        List<OrganizationCollectionImages>? organizationCollectionImages,
        List<OrganizationCollectionImages>? organizationCollectionObjects,
        List<OrganizationCollectionDocuments>? organizationCollectionDocuments,
        SourceDataItems? sourceOrganization,
        List<CollectionDataItems>? organizationChildCollection,
        String? barcodeLink,
        ConditionListDataItem? condition,
        CollectionAcquisitionDataItems? acquisition,
        SourceDataItems? moveTo,
        CollectionMoveThisItemDataItems? itemStatusType,
        bool? isVideo,
        num? collectionImageId
      }) {
    _id = id;
    _name = name;
    _status = status;
    _collectionDate = collectionDate;
    _description = description;
    _owner = owner;
    _itemType = itemType;
    _identifier = identifier;
    _collectionNotes = collectionNotes;
    _dimensionNotes = dimensionNotes;
    _collectionHeight = collectionHeight;
    _collectionLength = collectionLength;
    _collectionWidth = collectionWidth;
    _collectionHeightDimension = collectionHeightDimension;
    _collectionLengthDimension = collectionLengthDimension;
    _conditionId = conditionId;
    _collectionWidthDimension = collectionWidthDimension;
    _collectionDetailNotes = collectionDetailNotes;
    _itemCreator = itemCreator;
    _itemTitle = itemTitle;
    _itemDateCreated = itemDateCreated;
    _itemPlaceOfOrigin = itemPlaceOfOrigin;
    _itemWeight = itemWeight;
    _itemMaterials = itemMaterials;
    _itemDetailNotes = itemDetailNotes;
    _weightUnit = weightUnit;
    _organizationLocation = organizationLocation;
    _organizationSubcollection = organizationSubcollection;
    _organizationCollectionCategory = organizationCollectionCategory;
    _organizationDetail = organizationDetail;
    _organizationCollectionImages = organizationCollectionImages;
    _organizationCollectionObjects = organizationCollectionObjects;
    _organizationCollectionDocuments = organizationCollectionDocuments;
    _sourceOrganization = sourceOrganization;
    _organizationChildCollection = organizationChildCollection;
    _condition = condition;
    _acquisition = acquisition;
    _moveTo = moveTo;
    _barcodeLink = barcodeLink;
    _itemStatusType = itemStatusType;
    _isVideo = isVideo;
    _collectionImageId = collectionImageId;
  }

  CollectionDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _organizationCollectionId = json['organization_collection_id'];
    _name = json['name'];
    _status = json['status'];
    _collectionDate = json['collection_date'];
    _description = json['description'];
    _owner =
    json['owner'] != null ? SourceDataItems.fromJson(json['owner']) : null;
    _organizationCollectionBarcodes =
    json['organizationCollectionBarcodes'] != null ? CreateBarcodeData.fromJson(json['organizationCollectionBarcodes']) : null;
    _itemType = json['ItemType'] != null
        ? CollectionItemTypeListDataItem.fromJson(json['ItemType'])
        : null;
    _identifier = json['identifier'];
    _collectionNotes = json['collection_notes'];
    _dimensionNotes = json['dimension_notes'];
    _collectionHeight = json['collection_height'];
    _collectionLength = json['collection_length'];
    _collectionWidth = json['collection_width'];
    _collectionHeightDimension = json['collection_height_dimension'];
    _collectionLengthDimension = json['collection_length_dimension'];
    _conditionId = json['condition_id'];
    _collectionWidthDimension = json['collection_width_dimension'];
    _collectionDetailNotes = json['collection_detail_notes'];
    _itemCreator = json['item_creator'];
    _itemTitle = json['item_title'];
    _itemDateCreated = json['item_date_created'];
    _itemPlaceOfOrigin = json['item_place_of_origin'];
    _itemWeight = json['item_weight'];
    _itemMaterials = json['item_materials'];
    _itemDetailNotes = json['item_notes'];
    _weightUnit = json['weight_unit'];
    _isVideo = json['is_video'];
    _organizationLocation = json['organizationLocation'] != null ? CollectionLocationItems.fromJson(json['organizationLocation']) : null;
    _organizationSubcollection = json['organizationSubcollection'] != null ? SubCollectionListDataItems.fromJson(json['organizationSubcollection']) : null;
    _organizationCollectionCategory = json['organizationCollectionCategory'] != null ?
    CreateCategoryData.fromJson(json['organizationCollectionCategory']) : null;
    _organizationDetail = json['organizationDetail'] != null ? OrganizationDetail.fromJson(json['organizationDetail']) : null;
    if (json['organizationCollectionImages'] != null) {
      _organizationCollectionImages = [];
      json['organizationCollectionImages'].forEach((v) {
        _organizationCollectionImages?.add(OrganizationCollectionImages.fromJson(v));
      });
    }
    if (json['objectImages'] != null) {
      _organizationCollectionObjects = [];
      json['objectImages'].forEach((v) {
        _organizationCollectionObjects?.add(OrganizationCollectionImages.fromJson(v));
      });
    }
    if (json['organizationCollectionDocuments'] != null) {
      _organizationCollectionDocuments = [];
      json['organizationCollectionDocuments'].forEach((v) {
        _organizationCollectionDocuments?.add(OrganizationCollectionDocuments.fromJson(v));
      });
    }
    _sourceOrganization = json['sourceEntityContact'] != null ? SourceDataItems.fromJson(json['sourceEntityContact']) : null;

    if (json['OrganizationChildCollection'] != null) {
      var childCollectionList = json['OrganizationChildCollection'] as List?;

      if (childCollectionList?.isNotEmpty ?? false) {
        _organizationChildCollection = childCollectionList!.map((item) => CollectionDataItems.fromJson(item)).toList();
      }
    }
    _condition = json['condition'] != null
        ? ConditionListDataItem.fromJson(json['condition'])
        : null;
    _acquisition = json['Acquisition'] != null
        ? CollectionAcquisitionDataItems.fromJson(json['Acquisition'])
        : null;
    _moveTo = json['moveTo'] != null
        ? SourceDataItems.fromJson(json['moveTo'])
        : null;
    _itemStatusType = json['ItemStatusType'] != null
        ? CollectionMoveThisItemDataItems.fromJson(json['ItemStatusType'])
        : null;
    _barcodeLink = json['barcode_link'];
    _collectionImageId = json['collecton_image_id'];
  }

  int? _id;
  int? _organizationCollectionId;
  String? _name;
  bool? _status;
  String? _collectionDate;
  String? _description;
  SourceDataItems? _owner;
  CollectionItemTypeListDataItem? _itemType;
  String? _identifier;
  String? _collectionNotes;
  String? _dimensionNotes;
  num? _collectionHeight;
  num? _collectionLength;
  num? _collectionWidth;
  String? _collectionHeightDimension;
  String? _collectionLengthDimension;
  num? _conditionId;
  String? _collectionWidthDimension;
  String? _collectionDetailNotes;
  String? _itemCreator;
  String? _itemTitle;
  String? _itemDateCreated;
  String? _itemPlaceOfOrigin;
  String? _itemWeight;
  String? _itemMaterials;
  String? _itemDetailNotes;
  String? _weightUnit;
  CollectionLocationItems? _organizationLocation;
  CreateBarcodeData? _organizationCollectionBarcodes;
  SubCollectionListDataItems? _organizationSubcollection;
  CreateCategoryData? _organizationCollectionCategory;
  OrganizationDetail? _organizationDetail;
  List<OrganizationCollectionImages>? _organizationCollectionImages;
  List<OrganizationCollectionImages>? _organizationCollectionObjects;
  List<OrganizationCollectionDocuments>? _organizationCollectionDocuments;
  SourceDataItems? _sourceOrganization;
  List<CollectionDataItems>? _organizationChildCollection;
  ConditionListDataItem? _condition;
  CollectionAcquisitionDataItems? _acquisition;
  SourceDataItems? _moveTo;
  CollectionMoveThisItemDataItems? _itemStatusType;
  String? _barcodeLink;
  bool? _isVideo;
  num? _collectionImageId;

  int? get id => _id;
  int? get organizationCollectionId => _organizationCollectionId;
  set setOrganizationCollectionId(int? value) {
    _organizationCollectionId = value;
  }

  String? get name => _name;
  bool? get status => _status;
  String? get collectionDate => _collectionDate;
  String? get description => _description;
  SourceDataItems? get owner => _owner;
  CollectionItemTypeListDataItem? get itemType => _itemType;
  String? get identifier => _identifier;
  String? get collectionNotes => _collectionNotes;
  String? get dimensionNotes => _dimensionNotes;
  num? get collectionHeight => _collectionHeight;
  num? get collectionLength => _collectionLength;
  num? get collectionWidth => _collectionWidth;
  String? get collectionHeightDimension => _collectionHeightDimension;
  String? get collectionLengthDimension => _collectionLengthDimension;
  num? get conditionId => _conditionId;
  String? get collectionWidthDimension => _collectionWidthDimension;
  String? get collectionDetailNotes => _collectionDetailNotes;
  String? get itemCreator => _itemCreator;
  String? get itemTitle => _itemTitle;
  String? get itemDateCreated => _itemDateCreated;
  String? get itemPlaceOfOrigin => _itemPlaceOfOrigin;
  String? get itemWeight => _itemWeight;
  String? get itemMaterials => _itemMaterials;
  String? get itemDetailNotes => _itemDetailNotes;
  String? get weightUnit => _weightUnit;
  CollectionLocationItems? get organizationLocation => _organizationLocation;
  CreateBarcodeData? get organizationCollectionBarcodes => _organizationCollectionBarcodes;
  SubCollectionListDataItems? get organizationSubcollection => _organizationSubcollection;
  CreateCategoryData? get organizationCollectionCategory => _organizationCollectionCategory;
  OrganizationDetail? get organizationDetail => _organizationDetail;
  List<OrganizationCollectionImages>? get organizationCollectionImages => _organizationCollectionImages;
  List<OrganizationCollectionImages>? get organizationCollectionObjects => _organizationCollectionObjects;
  List<OrganizationCollectionDocuments>? get organizationCollectionDocuments => _organizationCollectionDocuments;
  SourceDataItems? get sourceOrganization => _sourceOrganization;
  List<CollectionDataItems>? get organizationChildCollection => _organizationChildCollection;
  ConditionListDataItem? get condition => _condition;
  CollectionAcquisitionDataItems? get acquisition => _acquisition;
  String? get barcodeLink => _barcodeLink;
  SourceDataItems? get moveTo => _moveTo;
  CollectionMoveThisItemDataItems? get itemStatusType => _itemStatusType;
  bool? get isVideo => _isVideo;
  num? get collectionImageId => _collectionImageId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    if (_organizationCollectionId != null) {
      map['organization_collection_id'] = _organizationCollectionId;
    }
    map['name'] = _name;
    map['status'] = _status;
    map['collection_date'] = _collectionDate;
    map['description'] = _description;
    if (_owner != null) {
      map['owner'] = _owner?.toJson();
    }
    if (_itemType != null) {
      map['ItemType'] = _itemType?.toJson();
    }
    map['identifier'] = _identifier;
    map['collection_notes'] = _collectionNotes;
    map['dimension_notes'] = _dimensionNotes;
    map['collection_height'] = _collectionHeight;
    map['collection_length'] = _collectionLength;
    map['collection_width'] = _collectionWidth;
    map['collection_height_dimension'] = _collectionHeightDimension;
    map['collection_length_dimension'] = _collectionLengthDimension;
    map['condition_id'] = _conditionId;
    map['collection_width_dimension'] = _collectionWidthDimension;
    map['collection_detail_notes'] = _collectionDetailNotes;
    map['item_creator'] = _itemCreator;
    map['item_title'] = _itemTitle;
    map['item_date_created'] = _itemDateCreated;
    map['item_place_of_origin'] = _itemPlaceOfOrigin;
    map['item_weight'] = _itemWeight;
    map['item_materials'] = _itemMaterials;
    map['item_notes'] = _itemDetailNotes;
    map['weight_unit'] = _weightUnit;
    if (_organizationLocation != null) {
      map['organizationLocation'] = _organizationLocation?.toJson();
    }

    if (_organizationCollectionBarcodes != null) {
      map['organizationCollectionBarcodes'] = _organizationCollectionBarcodes?.toJson();
    }

    if (_organizationSubcollection != null) {
      map['organizationSubcollection'] = _organizationSubcollection?.toJson();
    }
    if (_organizationCollectionCategory != null) {
      map['organizationCollectionCategory'] = _organizationCollectionCategory?.toJson();
    }
    if (_organizationDetail != null) {
      map['organizationDetail'] = _organizationDetail?.toJson();
    }
    if (_organizationCollectionImages != null) {
      map['organizationCollectionImages'] = _organizationCollectionImages?.map((v) => v.toJson()).toList();
    }
    if (_organizationCollectionObjects != null) {
      map['objectImages'] = _organizationCollectionObjects?.map((v) => v.toJson()).toList();
    }
    if (_organizationCollectionDocuments != null) {
      map['organizationCollectionDocuments'] = _organizationCollectionDocuments?.map((v) => v.toJson()).toList();
    }
    if (_sourceOrganization != null) {
      map['sourceOrganization'] = _sourceOrganization?.toJson();
    }
    if (_organizationChildCollection != null) {
      map['OrganizationChildCollection'] = _organizationChildCollection?.map((v) => v.toJson()).toList();
    }

    if (_condition != null) {
      map['condition'] = _condition?.toJson();
    }
    if (_acquisition != null) {
      map['acquisition'] = _acquisition?.toJson();
    }
    if (_moveTo != null) {
      map['moveTo'] = _moveTo?.toJson();
    }
    if (_itemStatusType != null) {
      map['ItemStatusType'] = _itemStatusType?.toJson();
    }
    map['barcode_link'] = _barcodeLink;
    map['is_video'] = _isVideo;
    map['collecton_image_id'] = _collectionImageId;
    return map;
  }
}