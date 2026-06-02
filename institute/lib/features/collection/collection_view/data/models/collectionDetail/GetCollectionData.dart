import 'OrganizationCollectionCategory.dart';
import 'OrganizationLocation.dart';
import 'OrganizationSubcollection.dart';
import 'SourceOrganization.dart';
import 'OrganizationDetail.dart';
import 'Owner.dart';
import 'Condition.dart';
import 'OrganizationCollectionImages.dart';
import 'dart:convert';

GetCollectionData dataFromJson(String str) => GetCollectionData.fromJson(json.decode(str));
String dataToJson(GetCollectionData data) => json.encode(data.toJson());
class GetCollectionData {
  GetCollectionData({
    num? id,
    String? name,
    bool? status,
    String? collectionDate,
    String? acquisitionMethod,
    OrganizationCollectionCategory? organizationCollectionCategory,
    OrganizationLocation? organizationLocation,
    OrganizationSubcollection? organizationSubcollection,
    List<dynamic>? organizationChildCollection,
    SourceOrganization? sourceOrganization,
    OrganizationDetail? organizationDetail,
    Owner? owner,
    Condition? condition,
    String? dimensionNotes,
    num? collectionHeight,
    num? collectionLength,
    num? collectionWidth,
    String? collectionHeightDimension,
    String? collectionLengthDimension,
    String? collectionWidthDimension,
    String? collectionDetailNotes,
    String? collectionNotes,
    String? itemWeight,
    String? weightUnit,
    List<OrganizationCollectionImages>? organizationCollectionImages,
    List<dynamic>? organizationCollectionDocuments,}){
    _id = id;
    _name = name;
    _status = status;
    _collectionDate = collectionDate;
    _acquisitionMethod = acquisitionMethod;
    _organizationCollectionCategory = organizationCollectionCategory;
    _organizationLocation = organizationLocation;
    _organizationSubcollection = organizationSubcollection;
    _organizationChildCollection = organizationChildCollection;
    _sourceOrganization = sourceOrganization;
    _organizationDetail = organizationDetail;
    _owner = owner;
    _condition = condition;
    _dimensionNotes = dimensionNotes;
    _collectionHeight = collectionHeight;
    _collectionLength = collectionLength;
    _collectionWidth = collectionWidth;
    _collectionHeightDimension = collectionHeightDimension;
    _collectionLengthDimension = collectionLengthDimension;
    _collectionWidthDimension = collectionWidthDimension;
    _collectionDetailNotes = collectionDetailNotes;
    _collectionNotes = collectionNotes;
    _itemWeight = itemWeight;
    _weightUnit = weightUnit;
    _organizationCollectionImages = organizationCollectionImages;
    _organizationCollectionDocuments = organizationCollectionDocuments;
  }

  GetCollectionData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
    _collectionDate = json['collection_date'];
    _acquisitionMethod = json['acquisition_method'];
    _organizationCollectionCategory = json['organizationCollectionCategory'] != null ? OrganizationCollectionCategory.fromJson(json['organizationCollectionCategory']) : null;
    _organizationLocation = json['organizationLocation'] != null ? OrganizationLocation.fromJson(json['organizationLocation']) : null;
    _organizationSubcollection = json['organizationSubcollection'] != null ? OrganizationSubcollection.fromJson(json['organizationSubcollection']) : null;
    if (json['OrganizationChildCollection'] != null) {
      _organizationChildCollection = [];
      // json['OrganizationChildCollection'].forEach((v) {
      //   _organizationChildCollection?.add(Dynamic.fromJson(v));
      // });
    }
    _sourceOrganization = json['sourceOrganization'] != null ? SourceOrganization.fromJson(json['sourceOrganization']) : null;
    _organizationDetail = json['organizationDetail'] != null ? OrganizationDetail.fromJson(json['organizationDetail']) : null;
    _owner = json['owner'] != null ? Owner.fromJson(json['owner']) : null;
    _condition = json['condition'] != null ? Condition.fromJson(json['condition']) : null;
    _dimensionNotes = json['dimension_notes'];
    _collectionHeight = json['collection_height'];
    _collectionLength = json['collection_length'];
    _collectionWidth = json['collection_width'];
    _collectionHeightDimension = json['collection_height_dimension'];
    _collectionLengthDimension = json['collection_length_dimension'];
    _collectionWidthDimension = json['collection_width_dimension'];
    _collectionDetailNotes = json['collection_detail_notes'];
    _collectionNotes = json['collection_notes'];
    _itemWeight = json['item_weight'];
    _weightUnit = json['weight_unit'];
    if (json['organizationCollectionImages'] != null) {
      _organizationCollectionImages = [];
      json['organizationCollectionImages'].forEach((v) {
        _organizationCollectionImages?.add(OrganizationCollectionImages.fromJson(v));
      });
    }
    if (json['organizationCollectionDocuments'] != null) {
      _organizationCollectionDocuments = [];
      // json['organizationCollectionDocuments'].forEach((v) {
      //   _organizationCollectionDocuments?.add(Dynamic.fromJson(v));
      // });
    }
  }
  num? _id;
  String? _name;
  bool? _status;
  String? _collectionDate;
  String? _acquisitionMethod;
  OrganizationCollectionCategory? _organizationCollectionCategory;
  OrganizationLocation? _organizationLocation;
  OrganizationSubcollection? _organizationSubcollection;
  List<dynamic>? _organizationChildCollection;
  SourceOrganization? _sourceOrganization;
  OrganizationDetail? _organizationDetail;
  Owner? _owner;
  Condition? _condition;
  String? _dimensionNotes;
  num? _collectionHeight;
  num? _collectionLength;
  num? _collectionWidth;
  String? _collectionHeightDimension;
  String? _collectionLengthDimension;
  String? _collectionWidthDimension;
  String? _collectionDetailNotes;
  String? _collectionNotes;
  String? _itemWeight;
  String? _weightUnit;
  List<OrganizationCollectionImages>? _organizationCollectionImages;
  List<dynamic>? _organizationCollectionDocuments;

  num? get id => _id;
  String? get name => _name;
  bool? get status => _status;
  String? get collectionDate => _collectionDate;
  String? get acquisitionMethod => _acquisitionMethod;
  OrganizationCollectionCategory? get organizationCollectionCategory => _organizationCollectionCategory;
  OrganizationLocation? get organizationLocation => _organizationLocation;
  OrganizationSubcollection? get organizationSubcollection => _organizationSubcollection;
  List<dynamic>? get organizationChildCollection => _organizationChildCollection;
  SourceOrganization? get sourceOrganization => _sourceOrganization;
  OrganizationDetail? get organizationDetail => _organizationDetail;
  Owner? get owner => _owner;
  Condition? get condition => _condition;
  String? get dimensionNotes => _dimensionNotes;
  num? get collectionHeight => _collectionHeight;
  num? get collectionLength => _collectionLength;
  num? get collectionWidth => _collectionWidth;
  String? get collectionHeightDimension => _collectionHeightDimension;
  String? get collectionLengthDimension => _collectionLengthDimension;
  String? get collectionWidthDimension => _collectionWidthDimension;
  String? get collectionDetailNotes => _collectionDetailNotes;
  String? get collectionNotes => _collectionNotes;
  String? get itemWeight => _itemWeight;
  String? get weightUnit => _weightUnit;
  List<OrganizationCollectionImages>? get organizationCollectionImages => _organizationCollectionImages;
  List<dynamic>? get organizationCollectionDocuments => _organizationCollectionDocuments;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;
    map['collection_date'] = _collectionDate;
    map['acquisition_method'] = _acquisitionMethod;
    if (_organizationCollectionCategory != null) {
      map['organizationCollectionCategory'] = _organizationCollectionCategory?.toJson();
    }
    if (_organizationLocation != null) {
      map['organizationLocation'] = _organizationLocation?.toJson();
    }
    if (_organizationSubcollection != null) {
      map['organizationSubcollection'] = _organizationSubcollection?.toJson();
    }
    if (_organizationChildCollection != null) {
      map['OrganizationChildCollection'] = _organizationChildCollection?.map((v) => v.toJson()).toList();
    }
    if (_sourceOrganization != null) {
      map['sourceOrganization'] = _sourceOrganization?.toJson();
    }
    if (_organizationDetail != null) {
      map['organizationDetail'] = _organizationDetail?.toJson();
    }
    if (_owner != null) {
      map['owner'] = _owner?.toJson();
    }
    if (_condition != null) {
      map['condition'] = _condition?.toJson();
    }
    map['dimension_notes'] = _dimensionNotes;
    map['collection_height'] = _collectionHeight;
    map['collection_length'] = _collectionLength;
    map['collection_width'] = _collectionWidth;
    map['collection_height_dimension'] = _collectionHeightDimension;
    map['collection_length_dimension'] = _collectionLengthDimension;
    map['collection_width_dimension'] = _collectionWidthDimension;
    map['collection_detail_notes'] = _collectionDetailNotes;
    map['collection_notes'] = _collectionNotes;
    map['item_weight'] = _itemWeight;
    map['weight_unit'] = _weightUnit;
    if (_organizationCollectionImages != null) {
      map['organizationCollectionImages'] = _organizationCollectionImages?.map((v) => v.toJson()).toList();
    }
    if (_organizationCollectionDocuments != null) {
      map['organizationCollectionDocuments'] = _organizationCollectionDocuments?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}