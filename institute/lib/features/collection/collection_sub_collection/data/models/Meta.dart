import 'dart:convert';

Meta metaFromJson(String str) => Meta.fromJson(json.decode(str));
String metaToJson(Meta data) => json.encode(data.toJson());

class Meta {
  Meta({
    int? totalItems,
    int? totalPages,
    int? currentPage,
  }) {
    _totalItems = totalItems;
    _totalPages = totalPages;
    _currentPage = currentPage;
  }

  Meta.fromJson(dynamic json) {
    _totalItems = json['totalItems'];
    _totalPages = json['totalPages'];
    _currentPage = json['currentPage'];
  }
  int? _totalItems;
  int? _totalPages;
  int? _currentPage;

  int? get totalItems => _totalItems;
  int? get totalPages => _totalPages;
  int? get currentPage => _currentPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = _totalItems;
    map['totalPages'] = _totalPages;
    map['currentPage'] = _currentPage;
    return map;
  }
}
