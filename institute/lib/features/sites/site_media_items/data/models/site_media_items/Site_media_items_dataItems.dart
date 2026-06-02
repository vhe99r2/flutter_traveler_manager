class SiteMediaItemsDataItems {
  String? name;

  SiteMediaItemsDataItems({
    name,
  });

  SiteMediaItemsDataItems.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['name'] = name;

    return data;
  }
}
