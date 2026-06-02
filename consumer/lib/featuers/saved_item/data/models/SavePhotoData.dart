
import 'package:tmo/featuers/saved_item/data/models/SavePhotoItems.dart';

import 'Meta.dart';
import 'dart:convert';

SavePhotoData dataFromJson(String str) => SavePhotoData.fromJson(json.decode(str));
String dataToJson(SavePhotoData data) => json.encode(data.toJson());
class SavePhotoData {
  SavePhotoData({
      List<SavePhotoItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  SavePhotoData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(SavePhotoItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<SavePhotoItems>? _items;
  Meta? _meta;

  List<SavePhotoItems>? get items => _items;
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