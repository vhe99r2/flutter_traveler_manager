import 'dart:convert';

import 'package:tmo_institution/features/collection/collection_barcode/data/models/BarcodeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/create_barcode/CreateBarcodeData.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

CollectionBarcodeData dataFromJson(String str) =>
    CollectionBarcodeData.fromJson(json.decode(str));
String dataToJson(CollectionBarcodeData data) => json.encode(data.toJson());

class CollectionBarcodeData {
  CollectionBarcodeData({
    List<BarcodeListDataItem>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  CollectionBarcodeData.fromJson(dynamic json) {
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
