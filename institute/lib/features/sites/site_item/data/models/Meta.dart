import 'dart:convert';

Metas metaFromJson(String str) => Metas.fromJson(json.decode(str));
String metaToJson(Metas data) => json.encode(data.toJson());
class Metas {
  Metas({
      num? totalItems, 
      num? totalPages, 
      num? currentPage,}){
    _totalItems = totalItems;
    _totalPages = totalPages;
    _currentPage = currentPage;
}

  Metas.fromJson(dynamic json) {
    _totalItems = json['totalItems'];
    _totalPages = json['totalPages'];
    _currentPage = json['currentPage'];
  }
  num? _totalItems;
  num? _totalPages;
  num? _currentPage;

  num? get totalItems => _totalItems;
  num? get totalPages => _totalPages;
  num? get currentPage => _currentPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = _totalItems;
    map['totalPages'] = _totalPages;
    map['currentPage'] = _currentPage;
    return map;
  }

}