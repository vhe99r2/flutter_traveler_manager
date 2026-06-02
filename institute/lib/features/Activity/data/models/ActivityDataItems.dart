import 'dart:convert';

ActivityDataItems itemsFromJson(String str) => ActivityDataItems.fromJson(json.decode(str));
String itemsToJson(ActivityDataItems data) => json.encode(data.toJson());
class ActivityDataItems {
  ActivityDataItems({
    String? name,
    String? imageLink,
    String? updatedFields,
    String? createdAt,
    String? thumbnail,
    int? collectionId,
    int?  childCollectionId,
    int? itemTypeId
  }){
    _name = name;
    _imageLink = imageLink;
    _updatedFields = updatedFields;
    _createdAt = createdAt;
    _collectionId=collectionId;
    _childCollectionId=childCollectionId;
    _itemTypeId=itemTypeId;
    _thumbnail = thumbnail;
}

  ActivityDataItems.fromJson(dynamic json) {
    _name = json['name'];
    _imageLink = json['image_link'];
    _updatedFields = json['updatedFields'];
    _createdAt = json['created_at'];
    _collectionId=json['collection_id'];
    _childCollectionId=json['child_collection_id'];
    _itemTypeId=json['item_type_id'];
    _thumbnail = json['video_thumbnail'];
  }
  String? _name;
  String? _imageLink;
  String? _updatedFields;
  String? _createdAt;
  int? _collectionId;
  int? _childCollectionId;
  int? _itemTypeId;
  String? _thumbnail;
  String? get name => _name;
  String? get imageLink => _imageLink;
  String? get updatedFields => _updatedFields;
  String? get createdAt => _createdAt;
  int? get  collectionId=>_collectionId;
  int? get childCollectionId=>_childCollectionId;
  int? get itemTypeId=>_itemTypeId;
  String? get thumbnail=>_thumbnail;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['image_link'] = _imageLink;
    map['updatedFields'] = _updatedFields;
    map['created_at'] = _createdAt;
    map['collection_id']=_collectionId;
    map['child_collection_id']=_childCollectionId;
    map['item_type_id']=_itemTypeId;
    map['video_thumbnail']=_thumbnail;
    return map;
  }

}