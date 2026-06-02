import 'CompanySizeItems.dart';
import 'Meta.dart';
import 'dart:convert';

CompanySizeData dataFromJson(String str) => CompanySizeData.fromJson(json.decode(str));
String dataToJson(CompanySizeData data) => json.encode(data.toJson());
class CompanySizeData {
  CompanySizeData({
      List<CompanySizeItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  CompanySizeData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(CompanySizeItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<CompanySizeItems>? _items;
  Meta? _meta;

  List<CompanySizeItems>? get items => _items;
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