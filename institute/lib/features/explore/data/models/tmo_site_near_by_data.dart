
import 'package:tmo_institution/features/explore/data/models/tmo_site_near_by_items.dart';

import 'Meta.dart';
import 'dart:convert';

TmoSiteNearByData dataFromJson(String str) => TmoSiteNearByData.fromJson(json.decode(str));
String dataToJson(TmoSiteNearByData data) => json.encode(data.toJson());
class TmoSiteNearByData {
  TmoSiteNearByData({
      List<TmoSiteNearByItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  TmoSiteNearByData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(TmoSiteNearByItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<TmoSiteNearByItems>? _items;
  Meta? _meta;

  List<TmoSiteNearByItems>? get items => _items;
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