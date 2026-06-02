import 'dart:convert';

Distance distanceFromJson(String str) => Distance.fromJson(json.decode(str));
String distanceToJson(Distance data) => json.encode(data.toJson());
class Distance {
  Distance({
      String? text, 
      num? value,}){
    _text = text;
    _value = value;
}

  Distance.fromJson(dynamic json) {
    _text = json['text'];
    _value = json['value'];
  }
  String? _text;
  num? _value;

  String? get text => _text;
  num? get value => _value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['text'] = _text;
    map['value'] = _value;
    return map;
  }

}