import 'dart:convert';

AddConnectionData dataFromJson(String str) => AddConnectionData.fromJson(json.decode(str));
String dataToJson(AddConnectionData data) => json.encode(data.toJson());
class AddConnectionData {
  AddConnectionData({
      num? id, 
      num? requesterId, 
      num? receiverId, 
      num? statusId, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _requesterId = requesterId;
    _receiverId = receiverId;
    _statusId = statusId;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  AddConnectionData.fromJson(dynamic json) {
    _id = json['id'];
    _requesterId = json['requester_id'];
    _receiverId = json['receiver_id'];
    _statusId = json['status_id'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  num? _requesterId;
  num? _receiverId;
  num? _statusId;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  num? get requesterId => _requesterId;
  num? get receiverId => _receiverId;
  num? get statusId => _statusId;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['requester_id'] = _requesterId;
    map['receiver_id'] = _receiverId;
    map['status_id'] = _statusId;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}