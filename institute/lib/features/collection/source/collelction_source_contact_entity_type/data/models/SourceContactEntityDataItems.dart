import 'dart:convert';

SourceContactEntityDataItems itemsFromJson(String str) =>
    SourceContactEntityDataItems.fromJson(json.decode(str));
String itemsToJson(SourceContactEntityDataItems data) =>
    json.encode(data.toJson());

class SourceContactEntityDataItems {
  SourceContactEntityDataItems({
    num? id,
    String? name,
  }) {
    _id = id;
    _name = name;
  }

  SourceContactEntityDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;

  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;

    return map;
  }
}
