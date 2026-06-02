import 'dart:convert';

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));
String itemsToJson(Items data) => json.encode(data.toJson());

class Items {
  Items({
    num? id,
    String? name,
    bool? status,
  }) {
    _id = id;
    _name = name;
    _status = status;
  }

  Items.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
  }
  num? _id;
  String? _name;
  bool? _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;

    return map;
  }
}
