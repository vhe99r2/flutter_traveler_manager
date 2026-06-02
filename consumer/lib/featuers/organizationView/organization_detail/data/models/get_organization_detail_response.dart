class GetOrganizationDetailResponse {
  GetOrganizationDetailData? data;
  String? message;
  dynamic? error;
  int? statusCode;

  GetOrganizationDetailResponse(
      {this.data, this.message, this.error, this.statusCode});

  GetOrganizationDetailResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? GetOrganizationDetailData.fromJson(json['data'])
        : null;
    message = json['message'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    data['error'] = this.error;
    data['statusCode'] = this.statusCode;
    return data;
  }
}

class GetOrganizationDetailData {
  int? id;
  String? name;
  bool? isFollow;
  String? bannerImage;
  String? organziationLocation;
  String? description;
  String? city;
  String? country;
  List<TmoSites>? tmoSites;
  List<OrganizationFollowers>? organizationFollowers;

  GetOrganizationDetailData(
      {this.id,
      this.name,
      this.isFollow,
      this.bannerImage,
      this.description,
       this.city,
       this.country,
      this.organziationLocation,
      this.tmoSites,
      this.organizationFollowers});

  GetOrganizationDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    isFollow = json['isFollow'];
    bannerImage = json['home_screen_image'];
    description = json['description'];
    city = json['city'];
    country = json['country'];
    organziationLocation = json['organziationLocation'];
    if (json['tmoSites'] != null) {
      tmoSites = <TmoSites>[];
      json['tmoSites'].forEach((v) {
        tmoSites!.add(new TmoSites.fromJson(v));
      });
    }
    if (json['organizationFollowers'] != null) {
      organizationFollowers = <OrganizationFollowers>[];
      json['organizationFollowers'].forEach((v) {
        organizationFollowers!.add(new OrganizationFollowers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['isFollow'] = this.isFollow;
    data['description'] = this.description;
    data['country']=this.country;
    data['city']=this.city;
    data['home_screen_image'] = this.bannerImage;
    data['organziationLocation'] = this.organziationLocation;
    if (this.tmoSites != null) {
      data['tmoSites'] = this.tmoSites!.map((v) => v.toJson()).toList();
    }
    if (this.organizationFollowers != null) {
      data['organizationFollowers'] =
          this.organizationFollowers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TmoSites {
  int? id;
  String? photoAlbumName;
  String? imageLink;
  String? location;

  TmoSites({this.id, this.photoAlbumName, this.imageLink, this.location});

  TmoSites.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    photoAlbumName = json['photoAlbumName'];
    imageLink = json['image_link'];
    location = json['siteAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['photoAlbumName'] = this.photoAlbumName;
    data['image_link'] = this.imageLink;
    data['siteAddress'] = this.location;
    return data;
  }
}

class OrganizationFollowers {
  int? id;
  String? firstName;
  String? lastName;
  String? profileImage;

  OrganizationFollowers(
      {this.id, this.firstName, this.lastName, this.profileImage});

  OrganizationFollowers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['profileImage'] = this.profileImage;
    return data;
  }
}
