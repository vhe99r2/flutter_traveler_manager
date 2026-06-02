import 'dart:ffi';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/profile/data/models/UserProfileSettings.dart';

import '../../features/profile/data/models/OrganisationDetail.dart';

class UserSessionService {
  bool? isRegional;
  LatLng? currentLocation;
  UserProfileSettings? profileSettings;
  bool? isDisableBack;
  String? organisationHomeImage;
  String? organisationLogo;
  String? organisationProfileImage;
  String? organisationBannerImage;
  String? organisationName;
  String? organisationMemberName;

  void clear() {
    isRegional=false;
    isDisableBack=false;
    currentLocation=null;
    profileSettings=null;
    organisationHomeImage=null;
    organisationLogo=null;
    organisationProfileImage=null;
    organisationBannerImage=null;
    organisationName=null;
    organisationMemberName=null;
  }
}