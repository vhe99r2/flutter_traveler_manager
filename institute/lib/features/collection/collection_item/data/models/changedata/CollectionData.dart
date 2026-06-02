import 'Items.dart';
import 'Meta.dart';
import 'dart:convert';

CollectionData dataFromJson(String str) => CollectionData.fromJson(json.decode(str));
String dataToJson(CollectionData data) => json.encode(data.toJson());
class CollectionData {
  CollectionData({
      List<Items>? items, 
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  CollectionData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(Items.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<Items>? _items;
  Meta? _meta;

  List<Items>? get items => _items;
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