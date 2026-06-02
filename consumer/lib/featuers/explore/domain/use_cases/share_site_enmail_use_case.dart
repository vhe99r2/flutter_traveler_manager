import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/invite_site_contact/Invite_site_contact_response.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class ShareSiteEnmailUseCase {
  final LocationRepository repository;
  ShareSiteEnmailUseCase(this.repository);
  Future<Either<Failure, SignupResponse>> call(
      ShareSiteEmailParams params) async {
    return await repository.shareSiteToEmail(params);
  }
}

class ShareSiteEmailParams {
  final int tmoSiteId;
  final List<Email> emails;

  ShareSiteEmailParams({
    required this.tmoSiteId,
    required this.emails,
  });

  Map<String, dynamic> toJson() {
    return {
      'invites': emails.map((e) => e.toJson()).toList(),
    };
  }
}

class Email {
  final String email;
  final String userType;
  final String countryCode;

  Email({
    required this.email,
    required this.userType,
    required this.countryCode
  });

  Map<String, dynamic> toJson() {
    return {
      'invitee_contact': email,
      'type': userType,
      'country_code':countryCode
    };
  }
}

