import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionOwnerData dataFromJson(String str) =>
    CollectionOwnerData.fromJson(json.decode(str));
String dataToJson(CollectionOwnerData data) => json.encode(data.toJson());

class CollectionOwnerData {
  CollectionOwnerdata({
    List<CollectionOwnerDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionOwnerData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CollectionOwnerDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CollectionOwnerDataItems>? _items;
  Meta? _meta;

  List<CollectionOwnerDataItems>? get items => _items;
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
