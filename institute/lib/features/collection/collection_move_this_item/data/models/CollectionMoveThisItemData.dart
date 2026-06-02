import 'dart:convert';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionMoveThisItemData dataFromJson(String str) =>
    CollectionMoveThisItemData.fromJson(json.decode(str));
String dataToJson(CollectionMoveThisItemData data) =>
    json.encode(data.toJson());

class CollectionMoveThisItemData {
  CollectionMoveThisItemdata({
    List<CollectionMoveThisItemDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionMoveThisItemData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CollectionMoveThisItemDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CollectionMoveThisItemDataItems>? _items;
  Meta? _meta;

  List<CollectionMoveThisItemDataItems>? get items => _items;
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
