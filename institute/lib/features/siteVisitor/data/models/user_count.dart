/// UserVisitedTmoSites : 1

class Count {
  Count({
      int? userVisitedTmoSites,}){
    _userVisitedTmoSites = userVisitedTmoSites;
}

  Count.fromJson(dynamic json) {
    _userVisitedTmoSites = json['UserVisitedTmoSites'];
  }
  int? _userVisitedTmoSites;
Count copyWith({  int? userVisitedTmoSites,
}) => Count(  userVisitedTmoSites: userVisitedTmoSites ?? _userVisitedTmoSites,
);
  int? get userVisitedTmoSites => _userVisitedTmoSites;

  Map<String, dynamic> toJson() {
    final map = <String, int?>{};
    map['UserVisitedTmoSites'] = _userVisitedTmoSites;
    return map;
  }

}