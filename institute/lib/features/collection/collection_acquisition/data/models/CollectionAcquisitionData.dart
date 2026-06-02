import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionAcquisitionData dataFromJson(String str) =>
    CollectionAcquisitionData.fromJson(json.decode(str));
String dataToJson(CollectionAcquisitionData data) => json.encode(data.toJson());

class CollectionAcquisitionData {
  CollectionAcquisitiondata({
    List<CollectionAcquisitionDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionAcquisitionData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CollectionAcquisitionDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CollectionAcquisitionDataItems>? _items;
  Meta? _meta;

  List<CollectionAcquisitionDataItems>? get items => _items;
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
