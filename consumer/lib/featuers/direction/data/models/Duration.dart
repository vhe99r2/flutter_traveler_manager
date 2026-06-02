import 'dart:convert';

Duration durationFromJson(String str) => Duration.fromJson(json.decode(str));
String durationToJson(Duration data) => json.encode(data.toJson());
class Duration {
  Duration({
      String? text, 
      num? value,}){
    _text = text;
    _value = value;
}

  Duration.fromJson(dynamic json) {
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