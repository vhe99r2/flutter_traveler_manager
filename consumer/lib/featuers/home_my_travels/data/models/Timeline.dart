/// min_year : 2024
/// max_year : 2025

class Timeline {
  Timeline({
      num? minYear, 
      num? maxYear,}){
    _minYear = minYear;
    _maxYear = maxYear;
}

  Timeline.fromJson(dynamic json) {
    _minYear = json['min_year'];
    _maxYear = json['max_year'];
  }
  num? _minYear;
  num? _maxYear;
Timeline copyWith({  num? minYear,
  num? maxYear,
}) => Timeline(  minYear: minYear ?? _minYear,
  maxYear: maxYear ?? _maxYear,
);
  num? get minYear => _minYear;
  num? get maxYear => _maxYear;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['min_year'] = _minYear;
    map['max_year'] = _maxYear;
    return map;
  }

}