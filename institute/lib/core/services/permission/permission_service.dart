import 'package:flutter/cupertino.dart';

abstract class PermissionService {
  Future requestPhotosPermission();

  Future<bool> handlePhotosPermission(BuildContext context);

  Future requestCameraPermission();

  Future<bool> handleCameraPermission(BuildContext context);

  Future requestLocationPermission();
  Future<bool> handleLocationPermission(BuildContext context);
  Future requestStoragePermission();
  Future<bool> handleStoragePermission(BuildContext context);
}