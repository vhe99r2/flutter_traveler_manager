class OrganizationSiteVideosResponse {
  List<OrganizationSiteVideosData>? data;
  String? message;
  Null error;
  int? statusCode;

  OrganizationSiteVideosResponse(
      {this.data, this.message, this.error, this.statusCode});

  OrganizationSiteVideosResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrganizationSiteVideosData>[];
      json['data'].forEach((v) {
        data!.add(OrganizationSiteVideosData.fromJson(v));
      });
    }
    message = json['message'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['error'] = error;
    data['statusCode'] = statusCode;
    return data;
  }
}

class OrganizationSiteVideosData {
  int? id;
  String? imageLink;
  int? organizationCollectionId;
  int? organizationChildCollectionId;
  bool? status;
  bool? isVideo;
  String? createdAt;
  String? updatedAt;
  String? videoThumbnail;

  OrganizationSiteVideosData({
    this.id,
    this.imageLink,
    this.organizationCollectionId,
    this.organizationChildCollectionId,
    this.status,
    this.isVideo,
    this.createdAt,
    this.updatedAt,
    this.videoThumbnail,
  });

  OrganizationSiteVideosData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageLink = json['image_link'];
    organizationCollectionId = json['organization_collection_id'];
    organizationChildCollectionId = json['organization_child_collection_id'];
    status = json['status'];
    isVideo = json['is_video'] ?? true; // Default to true for videos
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    videoThumbnail = json['video_thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['image_link'] = imageLink;
    data['organization_collection_id'] = organizationCollectionId;
    data['organization_child_collection_id'] = organizationChildCollectionId;
    data['status'] = status;
    data['is_video'] = isVideo;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['video_thumbnail'] = videoThumbnail;
    return data;
  }
}