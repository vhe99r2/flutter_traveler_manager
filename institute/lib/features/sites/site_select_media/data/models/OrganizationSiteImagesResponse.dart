class OrganizationSiteImagesResponse {
  List<OrganizationSiteImagesData>? data;
  String? message;
  Null error;
  int? statusCode;

  OrganizationSiteImagesResponse(
      {this.data, this.message, this.error, this.statusCode});

  OrganizationSiteImagesResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrganizationSiteImagesData>[];
      json['data'].forEach((v) {
        data!.add(OrganizationSiteImagesData.fromJson(v));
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

class OrganizationSiteImagesData {
  int? id;
  String? imageLink;
  int? videoId;
  int? objectImageId;
  String? videoLink;
  int? organizationCollectionId;
  bool? status;
  int? generatedId;
  String? createdAt;
  String? updatedAt;
  int? imageSource;

  OrganizationSiteImagesData(
      {this.id,
      this.imageLink,
      this.videoId,
        this.objectImageId,
      this.videoLink,
      this.organizationCollectionId,
      this.status,
      this.generatedId,
      this.createdAt,
      this.updatedAt,
        this.imageSource
      });

  OrganizationSiteImagesData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageLink = json['image_link'];
    organizationCollectionId = json['organization_collection_id'];
    generatedId = json['generated_id'] ?? 0;
    videoId = json['video_id'] ?? 0;
    objectImageId = json['object_image_id'] ?? 0;
    videoLink = json['video_link'] ?? "";
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imageSource = json['image_source'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['image_link'] = imageLink;
    data['organization_collection_id'] = organizationCollectionId;
    data['generated_id'] = generatedId ?? 0;
    data['video_id'] = videoId ?? 0;
    data['object_image_id'] = objectImageId ?? 0;
    data['video_link'] = videoLink ?? "";
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['image_source'] == imageSource ?? 0;
    return data;
  }
}
