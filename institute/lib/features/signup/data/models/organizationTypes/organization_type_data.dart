
import 'Meta.dart';
import 'organization_type_data_items.dart';


class OrganizationTypeData {
  OrganizationTypeData({
    List<OrganizationTypeDataItems>? items,
    Meta? meta,}){
    _items = items;
    _meta = meta;
  }

  OrganizationTypeData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(OrganizationTypeDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<OrganizationTypeDataItems>? _items;
  Meta? _meta;
  OrganizationTypeData copyWith({  List<OrganizationTypeDataItems>? items,
    Meta? meta,
  }) => OrganizationTypeData(  items: items ?? _items,
    meta: meta ?? _meta,
  );
  List<OrganizationTypeDataItems>? get items => _items;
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