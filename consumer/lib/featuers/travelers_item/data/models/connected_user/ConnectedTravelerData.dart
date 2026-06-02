import 'package:tmo/featuers/explore/data/models/Meta.dart';

import 'ConnectedTravelerDataItems.dart';
import 'dart:convert';

ConnectedTravelerData dataFromJson(String str) =>
    ConnectedTravelerData.fromJson(json.decode(str));
String dataToJson(ConnectedTravelerData data) => json.encode(data.toJson());

class ConnectedTravelerData {
  ConnectedTravelerData({
    List<ConnectedTravelerDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  ConnectedTravelerData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(ConnectedTravelerDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<ConnectedTravelerDataItems>? _items;
  Meta? _meta;

  List<ConnectedTravelerDataItems>? get items => _items;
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
