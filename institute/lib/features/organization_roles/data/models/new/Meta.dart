/// totalItems : 4
/// totalPages : 1
/// currentPage : 1

class Meta {
  Meta({
      int? totalItems,
    int? totalPages,
    int? currentPage,}){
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
Meta copyWith({  int? totalItems,
  int? totalPages,
  int? currentPage,
}) => Meta(  totalItems: totalItems ?? _totalItems,
  totalPages: totalPages ?? _totalPages,
  currentPage: currentPage ?? _currentPage,
);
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