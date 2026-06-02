import 'your_role_items.dart';
import 'Meta.dart';
import 'dart:convert';

YourRoleData dataFromJson(String str) => YourRoleData.fromJson(json.decode(str));
String dataToJson(YourRoleData data) => json.encode(data.toJson());
class YourRoleData {
  YourRoleData({
      List<YourRoleItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  YourRoleData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(YourRoleItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<YourRoleItems>? _items;
  Meta? _meta;

  List<YourRoleItems>? get items => _items;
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