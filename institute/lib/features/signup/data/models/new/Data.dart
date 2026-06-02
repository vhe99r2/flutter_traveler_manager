import 'Items.dart';
import 'Meta.dart';

/// items : [{"id":1,"name":"Cultural Center","is_regional":true,"status":true},{"id":2,"name":"Collector","is_regional":false,"status":true},{"id":3,"name":"City Hall","is_regional":true,"status":true},{"id":4,"name":"City/Town","is_regional":true,"status":true},{"id":5,"name":"Archaeological Site","is_regional":true,"status":true},{"id":6,"name":"Archive","is_regional":false,"status":true},{"id":7,"name":"Art Gallery","is_regional":false,"status":true},{"id":8,"name":"Art School","is_regional":false,"status":true},{"id":9,"name":"Cafe","is_regional":false,"status":true},{"id":10,"name":"Colony/Borough","is_regional":true,"status":true},{"id":11,"name":"Community Theater","is_regional":false,"status":true},{"id":12,"name":"Concert Venue","is_regional":false,"status":true},{"id":13,"name":"Design Institute","is_regional":false,"status":true},{"id":14,"name":"Film Studio","is_regional":false,"status":true},{"id":15,"name":"Historical Site","is_regional":true,"status":true},{"id":16,"name":"Historical Society","is_regional":true,"status":true},{"id":17,"name":"Library","is_regional":false,"status":true},{"id":18,"name":"Museum","is_regional":false,"status":true},{"id":19,"name":"Neighborhood/Suburb","is_regional":true,"status":true},{"id":20,"name":"Newspaper","is_regional":false,"status":true},{"id":21,"name":"Planetarium","is_regional":false,"status":true},{"id":22,"name":"Restaurant","is_regional":false,"status":true},{"id":23,"name":"School","is_regional":false,"status":true},{"id":24,"name":"Sports Venue","is_regional":false,"status":true},{"id":25,"name":"State/Province/Region","is_regional":true,"status":true},{"id":26,"name":"Store","is_regional":false,"status":true},{"id":27,"name":"Theater","is_regional":false,"status":true},{"id":28,"name":"University","is_regional":false,"status":true},{"id":29,"name":"Ward/District/Area","is_regional":true,"status":true},{"id":30,"name":"Zoo","is_regional":false,"status":true}]
/// meta : {"totalItems":30,"totalPages":1,"currentPage":"1"}

class Data {
  Data({
      List<Items>? items, 
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  Data.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(Items.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<Items>? _items;
  Meta? _meta;
Data copyWith({  List<Items>? items,
  Meta? meta,
}) => Data(  items: items ?? _items,
  meta: meta ?? _meta,
);
  List<Items>? get items => _items;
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