class HomeMyTravelsItems {
  int? tmoSiteId;
  String? photoAlbumName;
  String? siteAddress;
  String? location;
  bool? isIndoor;
  String? createdByUser;
  String? companyName;
  double? latitude;
  double? longitude;
  String? imageLink;
  bool? isHighlighted;
  String? visitedAt;
  num? visitedYear;

  HomeMyTravelsItems(
      {this.tmoSiteId,
        this.photoAlbumName,
        this.siteAddress,
        this.location,
        this.isIndoor,
        this.createdByUser,
        this.companyName,
        this.latitude,
        this.longitude,
        this.imageLink,
        this.isHighlighted,
        this.visitedAt,
      this.visitedYear});

  HomeMyTravelsItems.fromJson(Map<String, dynamic> json) {
    tmoSiteId = json['tmo_site_id'];
    photoAlbumName = json['photo_album_name'];
    siteAddress = json['site_address'];
    location = json['location_name'];
    isIndoor = json['isIndoor'];
    createdByUser = json['created_by_user'];
    companyName = json['company_name'];
    latitude = (json['latitude'] as num?)?.toDouble() ?? 0.0;
    longitude = (json['longitude'] as num?)?.toDouble() ?? 0.0;
    imageLink = json['image_link'];
    isHighlighted = json['isHighlighted'];
    visitedAt = json['visited_at'];
    visitedYear = json['visited_year'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tmo_site_id'] = this.tmoSiteId;
    data['photo_album_name'] = this.photoAlbumName;
    data['site_address'] = this.siteAddress;
    data['location_name'] = this.location;
    data['isIndoor'] = this.isIndoor;
    data['created_by_user'] = this.createdByUser;
    data['company_name'] = this.companyName;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['image_link'] = this.imageLink;
    data['isHighlighted'] = this.isHighlighted;
    data['visited_at'] = this.visitedAt;
    data['visited_year'] = this.visitedYear;
    return data;
  }
}
