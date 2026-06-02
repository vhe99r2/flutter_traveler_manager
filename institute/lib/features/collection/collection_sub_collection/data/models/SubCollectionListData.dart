import 'Meta.dart';
import 'dart:convert';

import 'SubCollectionListDataItems.dart';

SubCollectionListData dataFromJson(String str) => SubCollectionListData.fromJson(json.decode(str));
String dataToJson(SubCollectionListData data) => json.encode(data.toJson());
class SubCollectionListData {
  Subcollectionlistdata({
      List<SubCollectionListDataItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  SubCollectionListData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(SubCollectionListDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<SubCollectionListDataItems>? _items;
  Meta? _meta;

  List<SubCollectionListDataItems>? get items => _items;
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