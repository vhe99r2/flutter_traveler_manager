/// siteId : 396
/// id : 1
/// name : "English"

class LanguageOptionsData {
  LanguageOptionsData({
      num? siteId, 
      num? id, 
      String? name,}){
    _siteId = siteId;
    _id = id;
    _name = name;
}

  LanguageOptionsData.fromJson(dynamic json) {
    _siteId = json['siteId'];
    _id = json['id'];
    _name = json['name'];
  }
  num? _siteId;
  num? _id;
  String? _name;
  LanguageOptionsData copyWith({  num? siteId,
  num? id,
  String? name,
}) => LanguageOptionsData(  siteId: siteId ?? _siteId,
  id: id ?? _id,
  name: name ?? _name,
);
  num? get siteId => _siteId;
  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['siteId'] = _siteId;
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}