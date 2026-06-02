
import '../../../../explore/data/models/Meta.dart';
import 'lang_model.dart';


/// items : [{"id":1,"name":"English","code":"en","status":true}]
/// meta : {"totalItems":1,"totalPages":1,"currentPage":1}

class LanguageResponseData {
  LanguageResponseData({
      List<LanguageDataItems>? items,
      Meta? meta,}){
    _items = items;
    _meta = meta;
}

  LanguageResponseData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(LanguageDataItems.fromJson(v));
      });
    }
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<LanguageDataItems>? _items;
  Meta? _meta;
  LanguageResponseData copyWith({  List<LanguageDataItems>? items,
  Meta? meta,
}) => LanguageResponseData(  items: items ?? _items,
  meta: meta ?? _meta,
);
  List<LanguageDataItems>? get items => _items;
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