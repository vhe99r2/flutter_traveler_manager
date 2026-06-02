import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';

SourceEntityListData dataFromJson(String str) =>
    SourceEntityListData.fromJson(json.decode(str));
String dataToJson(SourceEntityListData data) => json.encode(data.toJson());

class SourceEntityListData {
  SourceEntityListData({
    List<SourceEntityDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  SourceEntityListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(SourceEntityDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<SourceEntityDataItems>? _items;
  Meta? _meta;

  List<SourceEntityDataItems>? get items => _items;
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
