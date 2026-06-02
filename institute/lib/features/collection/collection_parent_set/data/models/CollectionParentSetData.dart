import 'dart:convert';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionParentSetData dataFromJson(String str) =>
    CollectionParentSetData.fromJson(json.decode(str));
String dataToJson(CollectionParentSetData data) => json.encode(data.toJson());

class CollectionParentSetData {
  CollectionParentSetData({
    List<ParentSetListDataItem>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionParentSetData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(ParentSetListDataItem.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<ParentSetListDataItem>? _items;
  Meta? _meta;

  List<ParentSetListDataItem>? get items => _items;
  Meta? get meta => _meta;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_items != null) {
      map['items'] = _items?.map((v) => v.toJson()).toList();
    }
    if (_meta != null) {
      map['meta'] = _meta?.toJson();
    }
    return map;
  }
}
