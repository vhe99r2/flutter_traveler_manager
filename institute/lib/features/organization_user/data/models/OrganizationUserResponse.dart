import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/Meta.dart';

class OrganizationUserResponse {
  final List<OrganizationUserItem> items;
  final Meta meta;

  const OrganizationUserResponse({
    required this.items,
    required this.meta,
  });

  factory OrganizationUserResponse.fromJson(Map<String, dynamic> json) {
    return OrganizationUserResponse(
      items: (json['data']['items'] as List)
          .map((item) => OrganizationUserItem.fromJson(item))
          .toList(),
      meta: Meta.fromJson(json['data']['meta']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'items': items.map((item) => item.toJson()).toList(),
        'meta': meta.toJson(),
      },
    };
  }
}

class OrganizationUserItem {
  final int? id;
  final String? firstName;
  final String? lastName;
  final User? user;
  final bool? status;
  final OrganizationMemberRole? organizationMemberRole;

  const OrganizationUserItem({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.user,
    required this.status,
    required this.organizationMemberRole,
  });

  factory OrganizationUserItem.fromJson(dynamic json) {
    return OrganizationUserItem(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      user: User?.fromJson(json['user']),
      status: json['status'],
      organizationMemberRole:
      OrganizationMemberRole?.fromJson(json['roleOfAdmin']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'user': user?.toJson(),
      'status': status,
      'roleOfAdmin': organizationMemberRole?.toJson(),
    };
  }
}

class User {
  final int id;
  final String email;

  const User({
    required this.id,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
    };
  }
}

class OrganizationMemberRole {
  final int id;
  final String name;

  const OrganizationMemberRole({
    required this.id,
    required this.name,
  });

  factory OrganizationMemberRole.fromJson(Map<String, dynamic> json) {
    return OrganizationMemberRole(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}