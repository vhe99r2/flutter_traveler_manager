import '../Owner.dart';
import '../ItemType.dart';
import '../OrganizationLocation.dart';
import '../OrganizationSubcollection.dart';
import '../OrganizationCollectionCategory.dart';
import 'OrganizationDetail.dart';
import 'OrganizationCollectionImages.dart';
import 'OrganizationCollectionDocuments.dart';
import '../SourceOrganization.dart';
import '../OrganizationChildCollection.dart';
import '../Condition.dart';
import 'dart:convert';

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));
String itemsToJson(Items data) => json.encode(data.toJson());
class Items {
  Items({
      num? id, 
      String? name, 
      bool? status, 
      String? collectionDate, 
      String? acquisitionMethod, 
      String? description, 
      Owner? owner, 
      ItemType? itemType, 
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
      OrganizationLocation? organizationLocation, 
      OrganizationSubcollection? organizationSubcollection, 
      OrganizationCollectionCategory? organizationCollectionCategory, 
      OrganizationDetail? organizationDetail, 
      List<OrganizationCollectionImages>? organizationCollectionImages, 
      List<OrganizationCollectionDocuments>? organizationCollectionDocuments, 
      SourceOrganization? sourceOrganization, 
      OrganizationChildCollection? organizationChildCollection, 
      Condition? condition,}){
    _id = id;
    _name = name;
    _status = status;
    _collectionDate = collectionDate;
    _acquisitionMethod = acquisitionMethod;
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
    _organizationLocation = organizationLocation;
    _organizationSubcollection = organizationSubcollection;
    _organizationCollectionCategory = organizationCollectionCategory;
    _organizationDetail = organizationDetail;
    _organizationCollectionImages = organizationCollectionImages;
    _organizationCollectionDocuments = organizationCollectionDocuments;
    _sourceOrganization = sourceOrganization;
    _organizationChildCollection = organizationChildCollection;
    _condition = condition;
}

  Items.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
    _collectionDate = json['collection_date'];
    _acquisitionMethod = json['acquisition_method'];
    _description = json['description'];
    _owner = json['owner'] != null ? Owner.fromJson(json['owner']) : null;
    _itemType = json['ItemType'] != null ? ItemType.fromJson(json['ItemType']) : null;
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
    _organizationLocation = json['organizationLocation'] != null ? OrganizationLocation.fromJson(json['organizationLocation']) : null;
    _organizationSubcollection = json['organizationSubcollection'] != null ? OrganizationSubcollection.fromJson(json['organizationSubcollection']) : null;
    _organizationCollectionCategory = json['organizationCollectionCategory'] != null ? OrganizationCollectionCategory.fromJson(json['organizationCollectionCategory']) : null;
    _organizationDetail = json['organizationDetail'] != null ? OrganizationDetail.fromJson(json['organizationDetail']) : null;
    if (json['organizationCollectionImages'] != null) {
      _organizationCollectionImages = [];
      json['organizationCollectionImages'].forEach((v) {
        _organizationCollectionImages?.add(OrganizationCollectionImages.fromJson(v));
      });
    }
    if (json['organizationCollectionDocuments'] != null) {
      _organizationCollectionDocuments = [];
      json['organizationCollectionDocuments'].forEach((v) {
        _organizationCollectionDocuments?.add(OrganizationCollectionDocuments.fromJson(v));
      });
    }
    _sourceOrganization = json['sourceOrganization'] != null ? SourceOrganization.fromJson(json['sourceOrganization']) : null;
    _organizationChildCollection = json['OrganizationChildCollection'] != null ? OrganizationChildCollection.fromJson(json['OrganizationChildCollection']) : null;
    _condition = json['condition'] != null ? Condition.fromJson(json['condition']) : null;
  }
  num? _id;
  String? _name;
  bool? _status;
  String? _collectionDate;
  String? _acquisitionMethod;
  String? _description;
  Owner? _owner;
  ItemType? _itemType;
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
  OrganizationLocation? _organizationLocation;
  OrganizationSubcollection? _organizationSubcollection;
  OrganizationCollectionCategory? _organizationCollectionCategory;
  OrganizationDetail? _organizationDetail;
  List<OrganizationCollectionImages>? _organizationCollectionImages;
  List<OrganizationCollectionDocuments>? _organizationCollectionDocuments;
  SourceOrganization? _sourceOrganization;
  OrganizationChildCollection? _organizationChildCollection;
  Condition? _condition;

  num? get id => _id;
  String? get name => _name;
  bool? get status => _status;
  String? get collectionDate => _collectionDate;
  String? get acquisitionMethod => _acquisitionMethod;
  String? get description => _description;
  Owner? get owner => _owner;
  ItemType? get itemType => _itemType;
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
  OrganizationLocation? get organizationLocation => _organizationLocation;
  OrganizationSubcollection? get organizationSubcollection => _organizationSubcollection;
  OrganizationCollectionCategory? get organizationCollectionCategory => _organizationCollectionCategory;
  OrganizationDetail? get organizationDetail => _organizationDetail;
  List<OrganizationCollectionImages>? get organizationCollectionImages => _organizationCollectionImages;
  List<OrganizationCollectionDocuments>? get organizationCollectionDocuments => _organizationCollectionDocuments;
  SourceOrganization? get sourceOrganization => _sourceOrganization;
  OrganizationChildCollection? get organizationChildCollection => _organizationChildCollection;
  Condition? get condition => _condition;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;
    map['collection_date'] = _collectionDate;
    map['acquisition_method'] = _acquisitionMethod;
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
    if (_organizationLocation != null) {
      map['organizationLocation'] = _organizationLocation?.toJson();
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
    if (_organizationCollectionDocuments != null) {
      map['organizationCollectionDocuments'] = _organizationCollectionDocuments?.map((v) => v.toJson()).toList();
    }
    if (_sourceOrganization != null) {
      map['sourceOrganization'] = _sourceOrganization?.toJson();
    }
    if (_organizationChildCollection != null) {
      map['OrganizationChildCollection'] = _organizationChildCollection?.toJson();
    }
    if (_condition != null) {
      map['condition'] = _condition?.toJson();
    }
    return map;
  }

}