class CreateDuplicateSiteParams {
    int? siteId;
    bool? isChildSite;
    String? contentType;
    int? language;

  CreateDuplicateSiteParams({this.siteId,this.isChildSite,this.contentType,this.language});

  CreateDuplicateSiteParams.fromJson(Map<String, dynamic> json) {
    isChildSite = json['is_child_site'];
    siteId = json['site_id'];
    contentType = json['content_type'];
    language = json['language'];
}

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['site_id'] = siteId;
    data['is_child_site'] = isChildSite;
    data['content_type'] = contentType?.toUpperCase();
    data['language'] = language;
    return data;
  }
}
