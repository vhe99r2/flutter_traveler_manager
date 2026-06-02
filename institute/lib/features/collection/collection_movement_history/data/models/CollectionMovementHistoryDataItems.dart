import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';

import '../../../collection_location/data/models/CollectionLocationItems.dart';

CollectionMovementHistoryDataItems itemsFromJson(String str) =>
    CollectionMovementHistoryDataItems.fromJson(json.decode(str));
String itemsToJson(CollectionMovementHistoryDataItems data) =>
    json.encode(data.toJson());

class CollectionMovementHistoryDataItems {
  CollectionMovementHistoryDataItems(
      {num? id,
      String? name,
      num? createdBy,
      num? organizationDetailId,
      bool? status,
      String? createdAt,
      String? updatedAt,
      CollectionMoveThisItemDataItems? itemStatus,
      SourceEntityDataItems? moveItemDetail,
      CollectionLocationItems? locationDetail
      }) {
    _id = id;
    _name = name;
    _createdBy = createdBy;
    _organizationDetailId = organizationDetailId;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _itemStatus = itemStatus;
    _moveItemDetail = moveItemDetail;
  }

  CollectionMovementHistoryDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _createdBy = json['created_by'];
    _organizationDetailId = json['organization_detail_id'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _itemStatus = json['ItemStatus'] != null
        ? CollectionMoveThisItemDataItems.fromJson(json['ItemStatus'])
        : null;
    _moveItemDetail = json['moveItemDetail'] != null
        ? SourceEntityDataItems.fromJson(json['moveItemDetail'])
        : null;
    _locationDetail = json['orgLocation'] != null
        ? CollectionLocationItems.fromJson(json['orgLocation'])
        : null;
  }
  num? _id;
  String? _name;
  num? _createdBy;
  num? _organizationDetailId;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;
  CollectionMoveThisItemDataItems? _itemStatus;
  SourceEntityDataItems? _moveItemDetail;
  CollectionLocationItems? _locationDetail;

  num? get id => _id;
  String? get name => _name;
  num? get createdBy => _createdBy;
  num? get organizationDetailId => _organizationDetailId;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  CollectionMoveThisItemDataItems? get itemStatus => _itemStatus;
  SourceEntityDataItems? get moveItemDetail => _moveItemDetail;
  CollectionLocationItems? get locationDetail => _locationDetail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['created_by'] = _createdBy;
    map['organization_detail_id'] = _organizationDetailId;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['ItemStatus'] = _itemStatus;
    map['moveItemDetail'] = _moveItemDetail;
    map['orgLocation'] = _locationDetail;
    return map;
  }
}
