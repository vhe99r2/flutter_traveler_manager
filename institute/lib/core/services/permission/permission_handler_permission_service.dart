import 'package:easy_localization/easy_localization.dart';
import 'package:tmo_institution/core/services/permission/permission_service.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../widgets/app_alert_dialog.dart';

class PermissionHandlerPermissionService implements PermissionService {
  @override
  Future<PermissionStatus> requestCameraPermission() async {
    return await Permission.camera.request();
  }

  @override
  Future<PermissionStatus> requestPhotosPermission() async {
    return await Permission.photos.request();
  }

  @override
  Future<bool> handleCameraPermission(BuildContext context) async {
    PermissionStatus cameraPermissionStatus = await requestCameraPermission();

    if (cameraPermissionStatus != PermissionStatus.granted) {
      print(
          '😰 😰 😰 😰 😰 😰 Permission to camera was not granted! 😰 😰 😰 😰 😰 😰');
      await showDialog(
        context: context,
        builder: (context) => AppAlertDialog(
          onConfirm: () => openAppSettings(),
          title: 'Camera Permission',
          subtitle:
              'Camera permission should Be granted to use this feature, would you like to go to app settings to give camera permission?',
        ),
      );
      return false;
    }
    return true;
  }

  @override
  Future<bool> handlePhotosPermission(BuildContext context) async {
    PermissionStatus photosPermissionStatus = await requestPhotosPermission();

    if (photosPermissionStatus != PermissionStatus.granted) {
      print(
          '😰 😰 😰 😰 😰 😰 Permission to photos not granted! 😰 😰 😰 😰 😰 😰');
      await showDialog(
        context: context,
        builder: (context) => AppAlertDialog(
          onConfirm: () => openAppSettings(),
          title: 'Photos Permission',
          subtitle:
              'Photos permission should Be granted to use this feature, would you like to go to app settings to give photos permission?',
        ),
      );
      return false;
    }
    return true;
  }

  @override
  Future<bool> handleLocationPermission(BuildContext context) {
    // TODO: implement handleLocationPermission
    throw UnimplementedError();
  }

  @override
  Future<bool> handleStoragePermission(BuildContext context) async{
    PermissionStatus photosPermissionStatus = await requestStoragePermission();

    if (photosPermissionStatus != PermissionStatus.granted) {
      print(
          '😰 😰 😰 😰 😰 😰 Permission to storage not granted! 😰 😰 😰 😰 😰 😰');
      await showDialog(
      context: context,
      builder: (context) => AppAlertDialog(
        onConfirm: () => openAppSettings(),
        title: 'storage_permission'.tr(),
        subtitle:
        'storage_permission_should_be_granted_to_use_this_feature_would_you_like_to_go_to_app_settings_to_give_storage_permission',
      ),
      );
      return false;
    }
    return true;
  }

  @override
  Future<PermissionStatus> requestLocationPermission() async{
    return await Permission.location.request();
  }

  @override
  Future <PermissionStatus>  requestStoragePermission() async{
    return await Permission.storage.request();

  }
}
