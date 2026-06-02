import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

import 'dart:convert';
import 'SourceDataItems.dart';

SourceListData dataFromJson(String str) =>
    SourceListData.fromJson(json.decode(str));
String dataToJson(SourceListData data) => json.encode(data.toJson());

class SourceListData {
  SourceListData({
    List<SourceDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  SourceListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(SourceDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<SourceDataItems>? _items;
  Meta? _meta;

  List<SourceDataItems>? get items => _items;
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
