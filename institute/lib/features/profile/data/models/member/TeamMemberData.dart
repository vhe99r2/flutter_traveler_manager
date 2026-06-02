
import 'Meta.dart';
import 'dart:convert';
import 'TeamMemberItems.dart';

TeamMemberData dataFromJson(String str) => TeamMemberData.fromJson(json.decode(str));
String dataToJson(TeamMemberData data) => json.encode(data.toJson());
class TeamMemberData {
  TeamMemberData({
      List<TeamMemberItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}
  TeamMemberData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(TeamMemberItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<TeamMemberItems>? _items;
  Meta? _meta;

  List<TeamMemberItems>? get items => _items;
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