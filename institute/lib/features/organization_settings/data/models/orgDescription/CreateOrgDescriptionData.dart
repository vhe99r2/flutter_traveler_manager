import 'dart:convert';

CreateOrgDescriptionData dataFromJson(String str) => CreateOrgDescriptionData.fromJson(json.decode(str));
String dataToJson(CreateOrgDescriptionData data) => json.encode(data.toJson());
class CreateOrgDescriptionData {
  CreateOrgDescriptionData({
      num? id,
      String? description,
   }){
    _id = id;

    _description = description;

}

  CreateOrgDescriptionData.fromJson(dynamic json) {
    _id = json['id'];
    _description = json['description'];

  }
  num? _id;

  String? _description;


  num? get id => _id;
  String? get description => _description;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['description'] = _description;
    return map;
  }

}