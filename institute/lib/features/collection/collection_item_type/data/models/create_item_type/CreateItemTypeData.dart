import 'dart:convert';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

ItemTypeListData dataFromJson(String str) =>
    ItemTypeListData.fromJson(json.decode(str));
String dataToJson(ItemTypeListData data) => json.encode(data.toJson());

class ItemTypeListData {
  ItemTypeListData({
    List<CollectionItemTypeListDataItem>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  ItemTypeListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CollectionItemTypeListDataItem.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CollectionItemTypeListDataItem>? _items;
  Meta? _meta;

  List<CollectionItemTypeListDataItem>? get items => _items;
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
