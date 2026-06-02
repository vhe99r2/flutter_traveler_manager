import 'package:tmo_institution/features/purachase_history/data/model/purchase_history_items.dart';

import 'Meta.dart';

/// items : [{"id":109,"site_name":"Mohali","payment_intent_id":"pi_3RMQqwAiDbqGWPWk0pzqjfop","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organization_tmo_site_id":396,"created_at":"2025-05-08T09:34:55.048Z"},{"id":108,"payment_intent_id":"pi_3RMPJzAiDbqGWPWk1iHGxO3h","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organization_tmo_site_id":382,"created_at":"2025-05-08T07:56:48.069Z"},{"id":107,"payment_intent_id":"pi_3RMObIAiDbqGWPWk1mr5i1Qc","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organization_tmo_site_id":394,"created_at":"2025-05-08T07:10:36.231Z"},{"id":106,"payment_intent_id":"pi_3RMOaAAiDbqGWPWk1jAF9ZZB","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organization_tmo_site_id":394,"created_at":"2025-05-08T07:09:26.887Z"},{"id":105,"payment_intent_id":"pi_3RM4NRAiDbqGWPWk0H3D5Mqm","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organization_tmo_site_id":393,"created_at":"2025-05-07T09:34:58.173Z"},{"id":104,"payment_intent_id":"pi_3RM3BmAiDbqGWPWk0N5uFz33","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organization_tmo_site_id":392,"created_at":"2025-05-07T08:18:50.956Z"},{"id":103,"payment_intent_id":"pi_3RM39xAiDbqGWPWk03pBJFYc","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organization_tmo_site_id":392,"created_at":"2025-05-07T08:16:58.041Z"},{"id":102,"payment_intent_id":"pi_3RM2mrAiDbqGWPWk0nJa3EKW","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organization_tmo_site_id":391,"created_at":"2025-05-07T07:53:05.450Z"},{"id":101,"payment_intent_id":"pi_3RM2eoAiDbqGWPWk1ql032Ci","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"pending","organization_tmo_site_id":391,"created_at":"2025-05-07T07:44:46.339Z"},{"id":100,"payment_intent_id":"pi_3RM13kAiDbqGWPWk13YKNd0Q","site_name":"Mohali","adults":1,"childrens":0,"amount":2,"currency":"usd","payment_status":"success","organization_tmo_site_id":390,"created_at":"2025-05-07T06:02:24.501Z"}]
/// meta : {"totalItems":10,"totalPages":1,"currentPage":1}

class PurchaseHistoryData {
  Data({
      List<PurchaseHistoryItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  PurchaseHistoryData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(PurchaseHistoryItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<PurchaseHistoryItems>? _items;
  Meta? _meta;
  PurchaseHistoryData copyWith({  List<PurchaseHistoryItems>? items,
  Meta? meta,
}) => Data(  items: items ?? _items,
  meta: meta ?? _meta,
);
  List<PurchaseHistoryItems>? get items => _items;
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