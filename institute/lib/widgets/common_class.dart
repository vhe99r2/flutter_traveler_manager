import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

class CommonClass {
  static Color getColorForIndex(BuildContext context, int index) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    // Define colors for Light Mode
    final Color lightModeEvenColor = HexColor.fromHex("#F0F0F0");
    final Color lightModeOddColor = HexColor.fromHex("#F8F8F8");

    // Define colors for Dark Mode
    final Color darkModeEvenColor = HexColor.fromHex("#202020");
    final Color darkModeOddColor =
        HexColor.fromHex("#2A2A2A"); // Similar dark color

    if (isLightMode) {
      // Return alternating colors for Light Mode based on index
      return (index % 2 == 0) ? lightModeEvenColor : lightModeOddColor;
    } else {
      // Return alternating colors for Dark Mode based on index
      return (index % 2 == 0) ? darkModeEvenColor : darkModeOddColor;
    }
  }

  static Future<bool> requestLocationPermission(context,
      {showPopUp = true}) async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('txt_error_location_disabled'.tr());
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (showPopUp) {
          final bool isLightMode =
              Theme.of(context).brightness == Brightness.light;
          showCupertinoDialog(
            context: context,
            builder: (context) => CupertinoTheme(
              data: CupertinoThemeData(
                brightness: isLightMode ? Brightness.light : Brightness.dark,
              ),
              child: CupertinoAlertDialog(
                title: Text(
                  "alt_dlg_permission_title".tr(),
                  style: TextStyle(
                      color: isLightMode ? Colors.black : Colors.white),
                ),
                content: Text(
                  "alt_dlg_permission_txt_settings".tr(),
                  style: TextStyle(
                      color: isLightMode ? Colors.black : Colors.white),
                ),
                actions: [
                  CupertinoDialogAction(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("cancel".tr()),
                  ),
                  CupertinoDialogAction(
                    onPressed: () {
                      Navigator.pop(context);
                      openAppSettings(); // Opens the app settings
                    },
                    child: Text("go_to_settings".tr()),
                  ),
                ],
              ),
            ),
          );
        }
        return false;
      }
    }

    return true;
  }
}
