import 'package:tmo/featuers/explore/data/models/Meta.dart';

import 'dart:convert';

import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerDataItems.dart';

QRCodeScannerData dataFromJson(String str) =>
    QRCodeScannerData.fromJson(json.decode(str));
String dataToJson(QRCodeScannerData data) => json.encode(data.toJson());

class QRCodeScannerData {
  QRCodeScannerData({
    List<QRCodeScannerDataItems>? items,
    Meta? meta,
  }) {
    _items = items;
    _meta = meta;
  }

  QRCodeScannerData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(QRCodeScannerDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<QRCodeScannerDataItems>? _items;
  Meta? _meta;

  List<QRCodeScannerDataItems>? get items => _items;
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
