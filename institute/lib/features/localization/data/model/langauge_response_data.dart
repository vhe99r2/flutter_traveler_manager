/// id : 1
/// name : "English"
/// code : "en"
/// status : true
/// translation : "https://s3.amazonaws.com/app-i18n/en.json"

class LangaugeResponseData {
  LangaugeResponseData({
      num? id, 
      String? name, 
      String? code, 
      bool? status, 
      String? translation,}){
    _id = id;
    _name = name;
    _code = code;
    _status = status;
    _translation = translation;
}

  LangaugeResponseData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _code = json['code'];
    _status = json['status'];
    _translation = json['translation'];
  }
  num? _id;
  String? _name;
  String? _code;
  bool? _status;
  String? _translation;
  LangaugeResponseData copyWith({  num? id,
  String? name,
  String? code,
  bool? status,
  String? translation,
}) => LangaugeResponseData(  id: id ?? _id,
  name: name ?? _name,
  code: code ?? _code,
  status: status ?? _status,
  translation: translation ?? _translation,
);
  num? get id => _id;
  String? get name => _name;
  String? get code => _code;
  bool? get status => _status;
  String? get translation => _translation;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['code'] = _code;
    map['status'] = _status;
    map['translation'] = _translation;
    return map;
  }

}