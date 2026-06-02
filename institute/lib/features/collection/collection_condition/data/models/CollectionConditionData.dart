import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/create_condition/CreateConditionData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionConditionData dataFromJson(String str) =>
    CollectionConditionData.fromJson(json.decode(str));
String dataToJson(CollectionConditionData data) => json.encode(data.toJson());

class CollectionConditionData {
  CollectionConditionData({
    List<ConditionListDataItem>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionConditionData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(ConditionListDataItem.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<ConditionListDataItem>? _items;
  Meta? _meta;

  List<ConditionListDataItem>? get items => _items;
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
