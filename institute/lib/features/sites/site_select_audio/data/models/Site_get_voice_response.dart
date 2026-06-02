class SiteGetVoiceResponse {
  SiteGetVoiceData? data;
  String? message;
  Null error;
  int? statusCode;

  SiteGetVoiceResponse({this.data, this.message, this.error, this.statusCode});

  SiteGetVoiceResponse.fromJson(Map<String, dynamic> json) {
    data =
        json['data'] != null ? SiteGetVoiceData.fromJson(json['data']) : null;
    message = json['message'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    data['error'] = error;
    data['statusCode'] = statusCode;
    return data;
  }
}

class SiteGetVoiceData {
  List<Languages>? languages;
  List<Voices>? voices;

  SiteGetVoiceData({this.languages, this.voices});

  SiteGetVoiceData.fromJson(Map<String, dynamic> json) {
    if (json['languages'] != null) {
      languages = <Languages>[];
      json['languages'].forEach((v) {
        languages!.add(Languages.fromJson(v));
      });
    }
    if (json['voices'] != null) {
      voices = <Voices>[];
      json['voices'].forEach((v) {
        voices!.add(Voices.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (languages != null) {
      data['languages'] = languages!.map((v) => v.toJson()).toList();
    }
    if (voices != null) {
      data['voices'] = voices!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Languages {
  String? languageId;
  String? name;

  Languages({this.languageId, this.name});

  Languages.fromJson(Map<String, dynamic> json) {
    languageId = json['language_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['language_id'] = languageId;
    data['name'] = name;
    return data;
  }
}

class Voices {
  String? voiceId;
  String? name;
  String? previewUrl;

  Voices({this.voiceId, this.name, this.previewUrl});

  Voices.fromJson(Map<String, dynamic> json) {
    voiceId = json['voice_id'];
    name = json['name'];
    previewUrl = json['preview_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['voice_id'] = voiceId;
    data['name'] = name;
    data['preview_url'] = previewUrl;
    return data;
  }
}
