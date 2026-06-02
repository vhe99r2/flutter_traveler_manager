import 'package:tmo/featuers/explore/data/models/Meta.dart';

class GetHomeInvitationsResponse {
  GetHomeInvitationsData? data;
  String? message;
  Error? error;
  int? statusCode;

  GetHomeInvitationsResponse(
      {this.data, this.message, this.error, this.statusCode});

  GetHomeInvitationsResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null
        ? new GetHomeInvitationsData.fromJson(json['data'])
        : null;
    message = json['message'];
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    data['error'] = this.error;
    data['statusCode'] = this.statusCode;
    return data;
  }
}

class GetHomeInvitationsData {
  List<GetHomeInvitationsItems>? items;
  Meta? meta;

  GetHomeInvitationsData({this.items, this.meta});

  GetHomeInvitationsData.fromJson(Map<String, dynamic> json) {
    if (json['items'] != null) {
      items = <GetHomeInvitationsItems>[];
      json['items'].forEach((v) {
        items!.add(new GetHomeInvitationsItems.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class GetHomeInvitationsItems {
  int? id;
  String? username;
  String? firstName;
  String? lastName;
  String? profileImage;
  String? bannerImage;
  String? countryName;

  GetHomeInvitationsItems(
      {this.id,
      this.username,
      this.firstName,
      this.lastName,
      this.profileImage,
      this.bannerImage,
      this.countryName});

  GetHomeInvitationsItems.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    profileImage = json['profileImage'];
    bannerImage = json['bannerImage'];
    countryName = json['countryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['username'] = this.username;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['profileImage'] = this.profileImage;
    data['bannerImage'] = this.bannerImage;
    data['countryName'] = this.countryName;
    return data;
  }
}
