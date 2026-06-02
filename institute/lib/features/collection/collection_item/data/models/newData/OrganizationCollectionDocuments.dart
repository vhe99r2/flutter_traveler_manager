import 'dart:convert';

OrganizationCollectionDocuments organizationCollectionDocumentsFromJson(String str) => OrganizationCollectionDocuments.fromJson(json.decode(str));
String organizationCollectionDocumentsToJson(OrganizationCollectionDocuments data) => json.encode(data.toJson());
class OrganizationCollectionDocuments {
  OrganizationCollectionDocuments({
      num? id, 
      String? documentLink, 
      bool? status, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _documentLink = documentLink;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  OrganizationCollectionDocuments.fromJson(dynamic json) {
    _id = json['id'];
    _documentLink = json['document_link'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _documentLink;
  bool? _status;
  String? _createdAt;
  String? _updatedAt;

  num? get id => _id;
  String? get documentLink => _documentLink;
  bool? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['document_link'] = _documentLink;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}