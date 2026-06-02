import '../../../collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';

/// statusCode : 200
/// message : "Item status created successfully"
/// data : {"id":16,"name":"Purchased In","status_type":"IN"}

class AddInOutMethodResponse {
  AddInOutMethodResponse({
      num? statusCode, 
      String? message,
    CollectionMoveThisItemDataItems? data,}){
    _statusCode = statusCode;
    _message = message;
    _data = data;
}

  AddInOutMethodResponse.fromJson(dynamic json) {
    _statusCode = json['statusCode'];
    _message = json['message'];
    _data = json['data'] != null ? CollectionMoveThisItemDataItems.fromJson(json['data']) : null;
  }
  num? _statusCode;
  String? _message;
  CollectionMoveThisItemDataItems? _data;
AddInOutMethodResponse copyWith({  num? statusCode,
  String? message,
  CollectionMoveThisItemDataItems? data,
}) => AddInOutMethodResponse(  statusCode: statusCode ?? _statusCode,
  message: message ?? _message,
  data: data ?? _data,
);
  num? get statusCode => _statusCode;
  String? get message => _message;
  CollectionMoveThisItemDataItems? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['statusCode'] = _statusCode;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }

}