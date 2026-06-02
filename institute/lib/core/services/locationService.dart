import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationService with WidgetsBindingObserver {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  StreamSubscription<ServiceStatus>? _serviceStatusSubscription;
  BuildContext? _context;

  void setContext(BuildContext context) {
    _context = context;
  }

  void initialize() {
    WidgetsBinding.instance.addObserver(this);
    _serviceStatusSubscription = Geolocator.getServiceStatusStream().listen((status) {
      if (status == ServiceStatus.disabled) {
        _showEnableLocationDialog();
      }
    });
  }

  Future<void> askForPermission(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('location_permission'.tr()),
          content: Text('this_app_requires_location_permission_to_access_some_features_allow_it'.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('allow'.tr()),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('cancel'.tr()),
            ),
          ],
        );
      },
    );

    if (result == true) {
      await _checkAndRequestPermission();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('location_permission_denied'.tr())),
      );
    }
  }

  Future<void> _checkAndRequestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showEnableLocationDialog();
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      await Geolocator.requestPermission();
    }
  }

  void _showEnableLocationDialog() {
    if (_context == null) return;
    ScaffoldMessenger.of(_context!).showSnackBar(
      SnackBar(
        content: Text('please_enable_location_services'.tr()),
        action: SnackBarAction(
          label: 'label_header_setting'.tr(),
          onPressed: () {
            Geolocator.openLocationSettings();
          },
        ),
      ),
    );
  }

  void dispose() {
    _serviceStatusSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkAndRequestPermission();
    }
  }
}
