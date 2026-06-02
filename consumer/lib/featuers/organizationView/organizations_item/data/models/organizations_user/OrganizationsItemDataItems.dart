import 'dart:convert';

OrganizationsItemDataItem itemsFromJson(String str) =>
    OrganizationsItemDataItem.fromJson(json.decode(str));

String itemsToJson(OrganizationsItemDataItem data) =>
    json.encode(data.toJson());

class OrganizationsItemDataItem {
  final int? id;
  final String? name;
  final String? bannerImage;
  final String? city;
  final String? county;
  final Location? location;

  OrganizationsItemDataItem({
    this.id,
    this.name,
    this.bannerImage,
    this.city,
    this.county,
    this.location,
  });


  factory OrganizationsItemDataItem.fromJson(Map<String, dynamic> json) {
    return OrganizationsItemDataItem(
      id: json['id'] as int?,
      name: json['name'] as String?,
      bannerImage: json['bannerImage'] as String?,
      city: json['city'] as String?,
      county: json['country'] as String?,
      location: json['location'] != null &&
          json['location'] is Map<String, dynamic>
          ? Location.fromJson(json['location'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'bannerImage': bannerImage,
      'city': city,
      'country': county,
      'location': location?.toJson(),
    };
  }


}

class Location {
  final String? location; // Address
  final String? city;
  final String? country;

  Location({this.location, this.city, this.country});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      location: json['location'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'city': city,
      'country': country,
    };
  }
}
