import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

import 'dart:convert';

import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';

SourceContactListData dataFromJson(String str) =>
    SourceContactListData.fromJson(json.decode(str));
String dataToJson(SourceContactListData data) => json.encode(data.toJson());

class SourceContactListData {
  SourceContactListData({
    List<SourceContactDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  SourceContactListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(SourceContactDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<SourceContactDataItems>? _items;
  Meta? _meta;

  List<SourceContactDataItems>? get items => _items;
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
