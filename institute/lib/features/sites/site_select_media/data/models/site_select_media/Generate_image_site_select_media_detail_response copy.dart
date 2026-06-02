import 'dart:convert';

import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_items_dataItems.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_dataItems.dart';

GenerateImageSiteSelectMediaResponse
    GenerateImageSiteSelectMediaResponseFromJson(String str) =>
        GenerateImageSiteSelectMediaResponse.fromJson(json.decode(str));
String GenerateImageSiteSelectMediaResponseToJson(
        GenerateImageSiteSelectMediaResponse data) =>
    json.encode(data.toJson());

class GenerateImageSiteSelectMediaResponse {
  GenerateImageSiteSelectMediaData? data;
  String? message;
  Null error;
  int? statusCode;

  GenerateImageSiteSelectMediaResponse(
      {this.data, this.message, this.error, this.statusCode});

  GenerateImageSiteSelectMediaResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? GenerateImageSiteSelectMediaData.fromJson(json['data'])
        : null;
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

class GenerateImageSiteSelectMediaData {
  int? id;
  String? generatedImage;

  GenerateImageSiteSelectMediaData({this.id, this.generatedImage});

  GenerateImageSiteSelectMediaData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    generatedImage = json['generatedImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['generatedImage'] = generatedImage;
    return data;
  }
}
