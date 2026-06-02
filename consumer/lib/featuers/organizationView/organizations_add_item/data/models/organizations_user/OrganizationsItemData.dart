import 'package:tmo/featuers/explore/data/models/Meta.dart';

import 'dart:convert';

import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemDataItems.dart';

OrganizationsAddItemData dataFromJson(String str) =>
    OrganizationsAddItemData.fromJson(json.decode(str));
String dataToJson(OrganizationsAddItemData data) => json.encode(data.toJson());

class OrganizationsAddItemData {
  OrganizationsAddItemData({
    List<OrganizationsItemDataItem>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  OrganizationsAddItemData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(OrganizationsItemDataItem.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<OrganizationsItemDataItem>? _items;
  Meta? _meta;

  List<OrganizationsItemDataItem>? get items => _items;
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
