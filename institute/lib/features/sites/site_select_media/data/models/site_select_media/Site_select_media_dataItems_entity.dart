class SiteSelectMediaDataItemsEntity {
  final String? url;
  final int? selectedMediaId;
  final int? selectedMediaType;
  final int? cVideoId;
  final String? thumbnailUrl;


  SiteSelectMediaDataItemsEntity({
    required this.url,
    required this.selectedMediaId,
    required this.selectedMediaType,
    required this.cVideoId,
    this.thumbnailUrl,

  });

  factory SiteSelectMediaDataItemsEntity.fromJson(Map<String, dynamic> json) {
    return SiteSelectMediaDataItemsEntity(
      url: json['image_link'] as String?,
      selectedMediaId: json['organization_tmo_site_photo_id'] as int?,
      selectedMediaType: json['image_source'] as int?,
        cVideoId:json['c_video_id']  as int?
    );
  }

  Map<String, dynamic> toJson() => {
    'image_link': url,
    'organization_tmo_site_photo_id': selectedMediaId,
    'image_source': selectedMediaType,
    'c_video_id':cVideoId
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is SiteSelectMediaDataItemsEntity &&
              runtimeType == other.runtimeType &&
              url == other.url &&
              selectedMediaId == other.selectedMediaId &&
              selectedMediaType == other.selectedMediaType&&
               cVideoId==other.cVideoId  ;


  @override
  int get hashCode => Object.hash(url, selectedMediaId, selectedMediaType,cVideoId);
}