import 'dart:ffi';

import 'package:google_maps_flutter/google_maps_flutter.dart';

class NotificationClickService {
  String? siteId;
  String? ticketId;
  bool? isNotificationClick;
  bool? isLogin;
  bool? isLocationTracking;
  LatLng? currentLocation;
  LatLng? defluatLocation;
  DateTime? lastLocationCheck;


  void clear() {
    siteId = null;
    ticketId = null;
    isNotificationClick=null;
    currentLocation=null;
    isLogin =null;
    isLocationTracking=null;
    lastLocationCheck=null;
  }
}