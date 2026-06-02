class OrganizationSiteObjects {
  List<OrganizationSiteObjectsData>? data;
  String? message;
  Null error;
  int? statusCode;

  OrganizationSiteObjects(
      {this.data, this.message, this.error, this.statusCode});

  OrganizationSiteObjects.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrganizationSiteObjectsData>[];
      json['data'].forEach((v) {
        data!.add(OrganizationSiteObjectsData.fromJson(v));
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

class OrganizationSiteObjectsData {
  int? id;
  String? imageLink;
  int? organizationCollectionId;
  bool? status;
  String? createdAt;
  String? updatedAt;

  OrganizationSiteObjectsData(
      {this.id,
      this.imageLink,
      this.organizationCollectionId,
      this.status,
      this.createdAt,
      this.updatedAt});

  OrganizationSiteObjectsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageLink = json['image_link'];
    organizationCollectionId = json['organization_collection_id'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['image_link'] = imageLink;
    data['organization_collection_id'] = organizationCollectionId;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
