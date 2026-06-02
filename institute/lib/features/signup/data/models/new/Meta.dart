/// totalItems : 30
/// totalPages : 1
/// currentPage : "1"

class Meta {
  Meta({
      num? totalItems, 
      num? totalPages, 
      String? currentPage,}){
    _totalItems = totalItems;
    _totalPages = totalPages;
    _currentPage = currentPage;
}

  Meta.fromJson(dynamic json) {
    _totalItems = json['totalItems'];
    _totalPages = json['totalPages'];
    _currentPage = json['currentPage'];
  }
  num? _totalItems;
  num? _totalPages;
  String? _currentPage;
Meta copyWith({  num? totalItems,
  num? totalPages,
  String? currentPage,
}) => Meta(  totalItems: totalItems ?? _totalItems,
  totalPages: totalPages ?? _totalPages,
  currentPage: currentPage ?? _currentPage,
);
  num? get totalItems => _totalItems;
  num? get totalPages => _totalPages;
  String? get currentPage => _currentPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalItems'] = _totalItems;
    map['totalPages'] = _totalPages;
    map['currentPage'] = _currentPage;
    return map;
  }

}