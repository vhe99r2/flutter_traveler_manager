import 'package:tmo_institution/features/collection/collection_item/data/models/OrganizationCollectionImages.dart';

class AddPhotoResponse {
  List<OrganizationCollectionImages>? data;
  String? message;
  dynamic error;
  int? statusCode;

  AddPhotoResponse({this.data, this.message, this.error, this.statusCode});

  AddPhotoResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrganizationCollectionImages>[];
      json['data'].forEach((v) {
        data!.add(OrganizationCollectionImages.fromJson(v));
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
