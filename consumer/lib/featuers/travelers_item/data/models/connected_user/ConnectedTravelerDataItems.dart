import 'dart:convert';

ConnectedTravelerDataItems itemsFromJson(String str) =>
    ConnectedTravelerDataItems.fromJson(json.decode(str));
String itemsToJson(ConnectedTravelerDataItems data) =>
    json.encode(data.toJson());

class ConnectedTravelerDataItems {
  ConnectedTravelerDataItems({
    int? id,
    int? connectionId,
    String? username,
    String? firstName,
    String? lastName,
    String? profileImage,
    String? bannerImage,
    String? countryName,
  }) {
    _id = id;
    _connectionId = connectionId;
    _username = username;
    _firstName = firstName;
    _lastName = lastName;
    _profileImage = profileImage;
    _bannerImage = bannerImage;
    _countryName = countryName;
  }

  ConnectedTravelerDataItems.fromJson(dynamic json) {
    _id = json['id'];
    _connectionId = json['connectionId'];
    _username = json['username'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _profileImage = json['profileImage'];
    _bannerImage = json['bannerImage'];
    _countryName = json['countryName'];
  }
  int? _id;
  int? _connectionId;
  String? _username;
  String? _firstName;
  String? _lastName;
  String? _profileImage;
  String? _bannerImage;
  String? _countryName;

  int? get id => _id;
  int? get connectionId => _connectionId;
  String? get username => _username;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get profileImage => _profileImage;
  String? get bannerImage => _bannerImage;
  String? get countryName => _countryName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['connectionId'] = _connectionId;
    map['username'] = _username;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['profileImage'] = _profileImage;
    map['bannerImage'] = _bannerImage;
    map['countryName'] = _countryName;
    return map;
  }
}
