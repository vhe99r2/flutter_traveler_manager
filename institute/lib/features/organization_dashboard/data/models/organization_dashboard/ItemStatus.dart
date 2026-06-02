import 'dart:convert';

ItemsByEntity itemStatusFromJson(String str) => ItemsByEntity.fromJson(json.decode(str));
String itemStatusToJson(ItemsByEntity data) => json.encode(data.toJson());
class ItemsByEntity {
  ItemsByEntity({
      String? name, 
      num? percentage,
      num? total}){
    _name = name;
    _percentage = percentage;
    _total = total;
}

  ItemsByEntity.fromJson(dynamic json) {
    _name = json['name'];
    _percentage = json['percentage'];
    _total = json['total'];
  }
  String? _name;
  num? _percentage;
  num? _total;

  String? get name => _name;
  num? get percentage => _percentage;
  num? get total => _total;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['percentage'] = _percentage;
    map['total'] = _total;

    return map;
  }

}