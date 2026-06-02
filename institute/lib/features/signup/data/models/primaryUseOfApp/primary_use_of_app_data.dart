import 'dart:convert';

PrimaryUseOfAppData dataFromJson(String str) => PrimaryUseOfAppData.fromJson(json.decode(str));
String dataToJson(PrimaryUseOfAppData data) => json.encode(data.toJson());
class PrimaryUseOfAppData {
  PrimaryUseOfAppData({
      num? id, 
      String? name, 
      bool? status,}){
    _id = id;
    _name = name;
    _status = status;
}

  PrimaryUseOfAppData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _status = json['status'];
  }
  num? _id;
  String? _name;
  bool? _status;

  num? get id => _id;
  String? get name => _name;
  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['status'] = _status;
    return map;
  }

}