import 'dart:convert';

FetchOrgAudioResponse fetchOrgAudioResponseFromJson(String str) =>
    FetchOrgAudioResponse.fromJson(json.decode(str));

String fetchOrgAudioResponseToJson(FetchOrgAudioResponse data) =>
    json.encode(data.toJson());

class FetchOrgAudioResponse {
  List<OrgAudioData>? data;
  String? message;
  dynamic error;
  int? statusCode;

  FetchOrgAudioResponse({
    this.data,
    this.message,
    this.error,
    this.statusCode,
  });

  FetchOrgAudioResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrgAudioData>[];
      json['data'].forEach((v) {
        data!.add(OrgAudioData.fromJson(v));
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

class OrgAudioData {
  int? id;
  String? url;
  String? audioFileName; // New field for audio file name

  OrgAudioData({this.id, this.url, this.audioFileName});

  OrgAudioData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
    audioFileName = json['audio_file_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['url'] = url;
    data['audio_file_name'] = audioFileName;
    return data;
  }

  // Helper method to get display name
  String getDisplayName() {
    if (audioFileName != null && audioFileName!.isNotEmpty) {
      return audioFileName!;
    }
    // Fallback to filename from URL
    if (url != null) {
      return url!.split('/').last;
    }
    return 'Unknown Audio';
  }
}