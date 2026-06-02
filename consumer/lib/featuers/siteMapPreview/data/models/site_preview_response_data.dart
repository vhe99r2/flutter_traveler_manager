


import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'dart:convert';

SitePreviewResponseData dataFromJson(String str) => SitePreviewResponseData.fromJson(json.decode(str));
String dataToJson(SitePreviewResponseData data) => json.encode(data.toJson());
class SitePreviewResponseData {
  SitePreviewResponseData({
      List<TmoSiteNearByItems>? items}){
    _items = items;

}

  SitePreviewResponseData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(TmoSiteNearByItems.fromJson(v));
      });
    }
  }
  List<TmoSiteNearByItems>? _items;


  List<TmoSiteNearByItems>? get items => _items;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_items != null) {
      map['items'] = _items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}