/// id : 1
/// name : "English"
/// code : "en"
/// status : true

class LanguageDataItems {
  LanguageDataItems({
    int? id,
    String? name,
    String? code,
    bool? status,}){
    _id = id;
    _name = name;
    _code = code;
    _status = status;
  }

  LanguageDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _code = json['code'];
    _status = json['status'];
  }
  int? _id;
  String? _name;
  String? _code;
  bool? _status;
  LanguageDataItems copyWith({  int? id,
    String? name,
    String? code,
    bool? status,
  }) => LanguageDataItems(  id: id ?? _id,
    name: name ?? _name,
    code: code ?? _code,
    status: status ?? _status,
  );
  int? get id => _id;
  String? get name => _name;
  String? get code => _code;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['code'] = _code;
    map['status'] = _status;
    return map;
  }

}