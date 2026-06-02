class SiteSelectAudioDataItems {
  String? name;

  SiteSelectAudioDataItems({
    name,
  });

  SiteSelectAudioDataItems.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['name'] = name;

    return data;
  }
}
