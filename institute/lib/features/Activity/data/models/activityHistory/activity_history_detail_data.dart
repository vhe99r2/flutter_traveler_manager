import 'detail_final_data.dart';

/// name : "Indiv"
/// image_link : "http://localhost:3000/uploads/collection/images/424/1746000475411-image_picker_C3702F6B-0758-4D91-A0B7-8ECC3F266D8C-32140-00002E80D823A65A.png"
/// user_data : "ravi yadav"
/// collection_id : 424
/// child_collection_id : null
/// finalData : [{"updatedFields":"Created Item","updated_at":"2025-04-30T08:06:43.302Z"},{"updatedFields":"Updated Owner","updated_at":"2025-04-30T08:07:55.403Z"},{"updatedFields":"Updated Move To","updated_at":"2025-04-30T08:08:29.411Z"},{"updatedFields":"Updated Source Organization","updated_at":"2025-04-30T10:25:41.052Z"}]

class ActivityHistoryDetailData {
  ActivityHistoryDetailData({
      String? name, 
      String? imageLink, 
      String? videoThumbnail,
      num? collectionId, 
      dynamic childCollectionId, 
      List<DetailFinalData>? finalData,}){
    _name = name;
    _imageLink = imageLink;
    _collectionId = collectionId;
    _childCollectionId = childCollectionId;
    _finalData = finalData;
}

  ActivityHistoryDetailData.fromJson(dynamic json) {
    _name = json['name'];
    _imageLink = json['image_link'];
    _collectionId = json['collection_id'];
    _childCollectionId = json['child_collection_id'];
    _videoThumbnail = json['video_thumbnail'];
    if (json['finalData'] != null) {
      _finalData = [];
      json['finalData'].forEach((v) {
        _finalData?.add(DetailFinalData.fromJson(v));
      });
    }
  }
  String? _name;
  String? _imageLink;
  num? _collectionId;
  String? _videoThumbnail;
  dynamic _childCollectionId;
  List<DetailFinalData>? _finalData;
  ActivityHistoryDetailData copyWith({  String? name,
  String? imageLink,
  String? videoThumbnail,
  num? collectionId,
  dynamic childCollectionId,
  List<DetailFinalData>? finalData,
}) => ActivityHistoryDetailData(  name: name ?? _name,
  imageLink: imageLink ?? _imageLink,
  collectionId: collectionId ?? _collectionId,
  childCollectionId: childCollectionId ?? _childCollectionId,
  finalData: finalData ?? _finalData,
  videoThumbnail:   videoThumbnail
);
  String? get name => _name;
  String? get imageLink => _imageLink;
  String? get videoThumbnail => _videoThumbnail;
  num? get collectionId => _collectionId;
  dynamic get childCollectionId => _childCollectionId;
  List<DetailFinalData>? get finalData => _finalData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['image_link'] = _imageLink;
    map['video_thumbnail'] = _videoThumbnail;
    map['collection_id'] = _collectionId;
    map['child_collection_id'] = _childCollectionId;
    if (_finalData != null) {
      map['finalData'] = _finalData?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}