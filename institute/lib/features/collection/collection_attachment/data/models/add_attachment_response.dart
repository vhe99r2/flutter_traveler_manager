import 'package:tmo_institution/features/collection/collection_item/data/models/newData/OrganizationCollectionDocuments.dart';

class AddAttachmentResponse {
  List<OrganizationCollectionDocuments>? data;
  String? message;
  dynamic error;
  int? statusCode;

  AddAttachmentResponse({this.data, this.message, this.error, this.statusCode});

  AddAttachmentResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <OrganizationCollectionDocuments>[];
      json['data'].forEach((v) {
        data!.add(OrganizationCollectionDocuments.fromJson(v));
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
