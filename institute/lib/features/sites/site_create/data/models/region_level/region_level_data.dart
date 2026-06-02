
import '../../../../../Activity/data/models/Meta.dart';
import 'region_level_data_items.dart';

/// items : [{"id":1,"name":"City","status":true,"createdAt":"2025-04-17T05:04:06.852Z","updatedAt":"2025-04-17T05:04:06.852Z"},{"id":2,"name":"Country","status":true,"createdAt":"2025-04-17T06:14:13.582Z","updatedAt":"2025-04-17T06:14:13.582Z"},{"id":3,"name":"State/Province/Region","status":true,"createdAt":"2025-04-17T06:14:33.111Z","updatedAt":"2025-04-17T06:14:33.111Z"},{"id":4,"name":"Ward/District/Area","status":true,"createdAt":"2025-04-17T06:14:49.878Z","updatedAt":"2025-04-17T06:14:49.878Z"},{"id":5,"name":"Neighborhood/Suburb","status":true,"createdAt":"2025-04-17T06:15:19.233Z","updatedAt":"2025-04-17T06:15:19.233Z"},{"id":6,"name":"Colony/Borough","status":true,"createdAt":"2025-04-17T06:15:38.600Z","updatedAt":"2025-04-17T06:15:38.600Z"}]
/// meta : {"totalItems":6,"totalPages":1,"currentPage":1}

class RegionLevelData {
  RegionLevelData({
      List<RegionLevelDataItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  RegionLevelData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(RegionLevelDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<RegionLevelDataItems>? _items;
  Meta? _meta;
  RegionLevelData copyWith({  List<RegionLevelDataItems>? items,
  Meta? meta,
}) => RegionLevelData(  items: items ?? _items,
  meta: meta ?? _meta,
);
  List<RegionLevelDataItems>? get items => _items;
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