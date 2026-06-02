/// UserVisitedTmoSites : 2

class Count {
  Count({
      num? userVisitedTmoSites,}){
    _userVisitedTmoSites = userVisitedTmoSites;
}

  Count.fromJson(dynamic json) {
    _userVisitedTmoSites = json['UserVisitedTmoSites'];
  }
  num? _userVisitedTmoSites;
Count copyWith({  num? userVisitedTmoSites,
}) => Count(  userVisitedTmoSites: userVisitedTmoSites ?? _userVisitedTmoSites,
);
  num? get userVisitedTmoSites => _userVisitedTmoSites;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['UserVisitedTmoSites'] = _userVisitedTmoSites;
    return map;
  }

}