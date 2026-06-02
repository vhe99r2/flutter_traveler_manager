import 'dart:convert';

ItemType itemTypeFromJson(String str) => ItemType.fromJson(json.decode(str));
String itemTypeToJson(ItemType data) => json.encode(data.toJson());
class ItemType {
  ItemType({
      String? name, 
      String? percentage,
  }){
    _name = name;
    _percentage = percentage;
}

  ItemType.fromJson(dynamic json) {
    _name = json['name'];
    _percentage = json['percentage'];
  }
  String? _name;
  String? _percentage;

  String? get name => _name;
  String? get percentage => _percentage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['percentage'] = _percentage;
    return map;
  }

}