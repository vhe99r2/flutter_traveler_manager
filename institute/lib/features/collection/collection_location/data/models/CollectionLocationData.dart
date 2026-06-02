
import 'CollectionLocationItems.dart';
import 'Meta.dart';
import 'dart:convert';

CollectionLocationData dataFromJson(String str) => CollectionLocationData.fromJson(json.decode(str));
String dataToJson(CollectionLocationData data) => json.encode(data.toJson());
class CollectionLocationData {
  CollectionLocationData({
      List<CollectionLocationItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  CollectionLocationData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CollectionLocationItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CollectionLocationItems>? _items;
  Meta? _meta;

  List<CollectionLocationItems>? get items => _items;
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