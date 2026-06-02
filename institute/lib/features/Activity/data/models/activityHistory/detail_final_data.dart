/// updatedFields : "Created Item"
/// updated_at : "2025-04-30T08:06:43.302Z"

class DetailFinalData {
  DetailFinalData({
    String? name,
    String? updatedFields,
      String? updatedAt,}){
    _name= name;
    _updatedFields = updatedFields;
    _updatedAt = updatedAt;
}

  DetailFinalData.fromJson(dynamic json) {
    _name= json['name'];
    _updatedFields = json['updatedFields'];
    _updatedAt = json['updated_at'];
  }
  String? _name;
      String? _updatedFields;
  String? _updatedAt;
  DetailFinalData copyWith({  String? updatedFields,
  String? updatedAt,
}) => DetailFinalData(  updatedFields: updatedFields ?? _updatedFields,
  updatedAt: updatedAt ?? _updatedAt,
);
  String? get name => _name;
  String? get updatedFields => _updatedFields;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['updatedFields'] = _updatedFields;
    map['updated_at'] = _updatedAt;
    return map;
  }

}