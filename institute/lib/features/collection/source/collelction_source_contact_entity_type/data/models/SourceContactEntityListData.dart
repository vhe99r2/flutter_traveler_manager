import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';

SourceContactEntityListData dataFromJson(String str) =>
    SourceContactEntityListData.fromJson(json.decode(str));
String dataToJson(SourceContactEntityListData data) =>
    json.encode(data.toJson());

class SourceContactEntityListData {
  SourceContactEntityListData({
    List<SourceContactEntityDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  SourceContactEntityListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(SourceContactEntityDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<SourceContactEntityDataItems>? _items;
  Meta? _meta;

  List<SourceContactEntityDataItems>? get items => _items;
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
