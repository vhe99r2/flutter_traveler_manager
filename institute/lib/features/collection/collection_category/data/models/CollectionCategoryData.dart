import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCategoryData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionCategoryData dataFromJson(String str) =>
    CollectionCategoryData.fromJson(json.decode(str));
String dataToJson(CollectionCategoryData data) => json.encode(data.toJson());

class CollectionCategoryData {
  CollectionCategoryData({
    List<CreateCategoryData>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionCategoryData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CreateCategoryData.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CreateCategoryData>? _items;
  Meta? _meta;

  List<CreateCategoryData>? get items => _items;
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
