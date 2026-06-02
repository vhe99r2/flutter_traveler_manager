import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';

import 'OrganizationCollectionCategory.dart';
import 'OrganizationDetail.dart';
import 'OrganizationCollectionImages.dart';
import 'OrganizationCollectionDocuments.dart';
import 'dart:convert';

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));
String itemsToJson(Items data) => json.encode(data.toJson());

class Items {
  Items({
    num? id,
    String? name,
    bool? status,
    String? collectionDate,
    OrganizationCollectionCategory? organizationCollectionCategory,
    OrganizationDetail? organizationDetail,
    List<OrganizationCollectionImages>? organizationCollectionImages,
    List<OrganizationCollectionDocuments>? organizationCollectionDocuments,
    SourceDataItems? sourceOrganization,
  }) {
    _id = id;
    _name = name;
    _status = status;
    _collectionDate = collectionDate;
    _organizationCollectionCategory = organizationCollectionCategory;
    _organizationDetail = organizationDetail;
    _organizationCollectionImages = organizationCollectionImages;
    _organizationCollectionDocuments = organizationCollectionDocuments;
    _sourceOrganization = sourceOrganization;
  }

  Items.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
    _collectionDate = json['collection_date'];
    _organizationCollectionCategory =
        json['organizationCollectionCategory'] != null
            ? OrganizationCollectionCategory.fromJson(
                json['organizationCollectionCategory'])
            : null;
    _organizationDetail = json['organizationDetail'] != null
        ? OrganizationDetail.fromJson(json['organizationDetail'])
        : null;
    if (json['organizationCollectionImages'] != null) {
      _organizationCollectionImages = [];
      json['organizationCollectionImages'].forEach((v) {
        _organizationCollectionImages
            ?.add(OrganizationCollectionImages.fromJson(v));
      });
    }
    if (json['organizationCollectionDocuments'] != null) {
      _organizationCollectionDocuments = [];
      json['organizationCollectionDocuments'].forEach((v) {
        _organizationCollectionDocuments
            ?.add(OrganizationCollectionDocuments.fromJson(v));
      });
    }
    _sourceOrganization = json['sourceOrganization'] != null
        ? SourceDataItems.fromJson(json['sourceOrganization'])
        : null;
  }
  num? _id;
  String? _name;
  bool? _status;
  String? _collectionDate;
  OrganizationCollectionCategory? _organizationCollectionCategory;
  OrganizationDetail? _organizationDetail;
  List<OrganizationCollectionImages>? _organizationCollectionImages;
  List<OrganizationCollectionDocuments>? _organizationCollectionDocuments;
  SourceDataItems? _sourceOrganization;

  num? get id => _id;
  String? get name => _name;
  bool? get status => _status;
  String? get collectionDate => _collectionDate;
  OrganizationCollectionCategory? get organizationCollectionCategory =>
      _organizationCollectionCategory;
  OrganizationDetail? get organizationDetail => _organizationDetail;
  List<OrganizationCollectionImages>? get organizationCollectionImages =>
      _organizationCollectionImages;
  List<OrganizationCollectionDocuments>? get organizationCollectionDocuments =>
      _organizationCollectionDocuments;
  SourceDataItems? get sourceOrganization => _sourceOrganization;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;
    map['collection_date'] = _collectionDate;
    if (_organizationCollectionCategory != null) {
      map['organizationCollectionCategory'] =
          _organizationCollectionCategory?.toJson();
    }
    if (_organizationDetail != null) {
      map['organizationDetail'] = _organizationDetail?.toJson();
    }
    if (_organizationCollectionImages != null) {
      map['organizationCollectionImages'] =
          _organizationCollectionImages?.map((v) => v.toJson()).toList();
    }
    if (_organizationCollectionDocuments != null) {
      map['organizationCollectionDocuments'] =
          _organizationCollectionDocuments?.map((v) => v.toJson()).toList();
    }
    if (_sourceOrganization != null) {
      map['sourceOrganization'] = _sourceOrganization?.toJson();
    }
    return map;
  }
}
