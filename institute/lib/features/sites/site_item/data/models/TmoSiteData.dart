import '../../../../explore/data/models/Meta.dart';
import 'dart:convert';

import 'TmoSiteDataItems.dart';

TmoSiteData dataFromJson(String str) => TmoSiteData.fromJson(json.decode(str));
String dataToJson(TmoSiteData data) => json.encode(data.toJson());

class TmoSiteData {
  TmoSiteData({
    List<TmoSiteDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  TmoSiteData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(TmoSiteDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<TmoSiteDataItems>? _items;
  Meta? _meta;

  List<TmoSiteDataItems>? get items => _items;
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

class Meta {
  Meta({
    int? totalItems,
    int? totalPages,
    int? currentPage,
  }) {
    _totalItems = totalItems;
    _totalPages = totalPages;
    _currentPage = currentPage;
  }

  Meta.fromJson(dynamic json) {
    _totalItems = json['totalItems'];
    _totalPages = json['totalPages'];
    _currentPage = json['currentPage'];
  }
  int? _totalItems;
  int? _totalPages;
  int? _currentPage;

  int? get totalItems => _totalItems;
  int? get totalPages => _totalPages;
  int? get currentPage => _currentPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = _totalItems;
    map['totalPages'] = _totalPages;
    map['currentPage'] = _currentPage;
    return map;
  }
}