import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';

class CollectionItemData {
  int? id;
  String? name;
  bool? status;
  int? itemTypeId;
  String? collectionDate;
  String? description;
  String? createdAt;
  // SourceEntityContact? sourceEntityContact;
  String? imageLink;
  String? videoThumbnail;
  bool? isVideo;
  CollectionMoveThisItemDataItems? itemStatusType;

  CollectionItemData(
      {this.id,
      this.name,
      this.status,
      this.itemTypeId,
      this.collectionDate,
      this.description,
      this.createdAt,
      // this.sourceEntityContact,
      this.imageLink,
      this.videoThumbnail,
      this.isVideo,
      this.itemStatusType});

  CollectionItemData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    itemTypeId=json['item_type_id'];
    collectionDate = json['collection_date'];
    description = json['description'];
    createdAt = json['created_at'];
    // sourceEntityContact = json['sourceEntityContact'] != null
    //     ? SourceEntityContact.fromJson(json['sourceEntityContact'])
    //     : null;
    imageLink = json['image_link'];
    videoThumbnail = json['video_thumbnail'];
    isVideo = json['is_video'];
    itemStatusType = json['ItemStatusType'] != null
        ? CollectionMoveThisItemDataItems.fromJson(json['ItemStatusType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['item_type_id']=itemTypeId;
    data['collection_date'] = collectionDate;
    data['description'] = description;
    data['created_at'] = createdAt;
    // if (sourceEntityContact != null) {
    //   data['sourceEntityContact'] = sourceEntityContact!.toJson();
    // }
    data['image_link'] = imageLink;
    data['video_thumbnail'] = videoThumbnail;
    data['is_video'] = isVideo;
    data['ItemStatusType'] = itemStatusType;
    return data;
  }
}
