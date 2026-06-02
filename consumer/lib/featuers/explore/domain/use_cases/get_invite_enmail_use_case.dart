import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/invite_site_contact/Invite_site_contact_response.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GetInviteTmoEmailUseCase {
  final LocationRepository repository;
  GetInviteTmoEmailUseCase(this.repository);
  Future<Either<Failure, InviteSiteContactResponse>> call(
      InviteTmoEmailParams params) async {
    return await repository.getInviteTmoEmail(params);
  }
}

class InviteTmoEmailParams {
  final int tmoSiteId;
  final int ticketId;
  final List<Email> emails;

  InviteTmoEmailParams({
    required this.tmoSiteId,
    required this.ticketId,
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

  Email({
    required this.email,
    required this.userType,
  });

  Map<String, dynamic> toJson() {
    return {
      'invitee_contact': email,
      'type': userType,
    };
  }
}

class PhoneNumber {
  final String phoneNumber;
  final String userType;

  PhoneNumber({
    required this.phoneNumber,
    required this.userType,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone_number': phoneNumber,
      'userType': userType,
    };
  }
}
