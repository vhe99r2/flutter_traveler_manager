import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_barcode/data/models/BarcodeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

BarcodeListData dataFromJson(String str) =>
    BarcodeListData.fromJson(json.decode(str));
String dataToJson(BarcodeListData data) => json.encode(data.toJson());

class BarcodeListData {
  BarcodeListData({
    List<BarcodeListDataItem>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  BarcodeListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(BarcodeListDataItem.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<BarcodeListDataItem>? _items;
  Meta? _meta;

  List<BarcodeListDataItem>? get items => _items;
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
