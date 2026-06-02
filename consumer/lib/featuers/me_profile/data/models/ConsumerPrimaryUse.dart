import 'dart:convert';

ConsumerPrimaryUse consumerPrimaryUseFromJson(String str) => ConsumerPrimaryUse.fromJson(json.decode(str));
String consumerPrimaryUseToJson(ConsumerPrimaryUse data) => json.encode(data.toJson());
class ConsumerPrimaryUse {
  ConsumerPrimaryUse({
      String? name,}){
    _name = name;
}

  ConsumerPrimaryUse.fromJson(dynamic json) {
    _name = json['name'];
  }
  String? _name;

  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    return map;
  }

}