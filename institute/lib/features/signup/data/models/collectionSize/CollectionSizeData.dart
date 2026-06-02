import 'package:tmo_institution/features/signup/data/models/yourRole/Meta.dart';

import 'CollectionSizeItems.dart';
import 'dart:convert';

CollectionSizeData dataFromJson(String str) =>
    CollectionSizeData.fromJson(json.decode(str));
String dataToJson(CollectionSizeData data) => json.encode(data.toJson());

class CollectionSizeData {
  CollectionSizeData({
    List<CollectionSizeItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionSizeData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CollectionSizeItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CollectionSizeItems>? _items;
  Meta? _meta;

  List<CollectionSizeItems>? get items => _items;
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
