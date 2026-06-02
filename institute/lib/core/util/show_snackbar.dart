import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo_institution/core/constant/other/top_snackbar_flutter.dart';
import 'package:easy_localization/easy_localization.dart';
void showSnackBar(BuildContext context, String message) {
  final bool isLightMode = Theme.of(context).brightness == Brightness.light;

  // Dismiss the previous SnackBar if it exists
  if (previousEntry != null) {
    previousEntry!.remove(); // Remove the previous SnackBar
    previousEntry = null; // Reset the reference
  }

  showTopSnackBar(
    Overlay.of(context),
    CustomSnackBar.success(
        message: message,
        textStyle: Theme.of(context).textTheme.labelSmall!.copyWith(
            fontSize: 16, color: isLightMode ? Colors.black : Colors.white),
        icon: null,
        backgroundColor: isLightMode ? Colors.white : Colors.black),
  );
}


void showSnackBarNoInternet(BuildContext context) {
  final bool isLightMode = Theme.of(context).brightness == Brightness.light;

  // Dismiss the previous SnackBar if it exists
  if (previousEntry != null) {
    previousEntry!.remove(); // Remove the previous SnackBar
    previousEntry = null; // Reset the reference
  }

  showTopSnackBar(
    Overlay.of(context),
    CustomSnackBar.success(
        message: "error_message_no_internet_available".tr(),
        textStyle: Theme.of(context).textTheme.labelSmall!.copyWith(
            fontSize: 16, color: isLightMode ? Colors.black : Colors.white),
        icon: null,
        backgroundColor: isLightMode ? Colors.white : Colors.black),
  );
}

   EditBackPopUp(BuildContext context,VoidCallback onUpdate) {
  return showCupertinoDialog(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      title:  Text("discard_Changes_heading".tr()),
      content:  Text("discard_Changes_description".tr()),
      actions: <Widget>[
        CupertinoDialogAction(
          child:  Text('cancel'.tr()),
          onPressed: () => Navigator.of(context).pop(),
        ),
        CupertinoDialogAction(
          isDestructiveAction: true,
          onPressed: () {
            Navigator.of(context).pop();
            onUpdate(); // Trigger the callback when the "Delete" button is pressed
          },
          child:  Text('discard'.tr()),
        ),
      ],
    ),
  );
}


// locationEnableSettingDialog(BuildContext context, VoidCallback onUpdate, VoidCallback onCancel) {
//   return showCupertinoDialog(
//     context: context,
//     barrierDismissible: false, // Prevent dismissing by tapping outside
//     builder: (context) => CupertinoAlertDialog(
//       title: Text("Location Services Disabled"),
//       content: Text("Location services are disabled. Enable them for the best experience or continue without location features."),
//       actions: <Widget>[
//         CupertinoDialogAction(
//           onPressed: () {
//             Navigator.of(context).pop();
//             onCancel(); // User chose to continue without location
//           },
//           child: Text('Continue Without Location'),
//         ),
//         CupertinoDialogAction(
//           isDefaultAction: true,
//           onPressed: () {
//             onUpdate(); // Trigger the callback when "Open Settings" is pressed
//           },
//           child: Text('Open Settings'),
//         ),
//       ],
//     ),
//   );
// }
 locationEnableSettingDialog(
    BuildContext context,
    VoidCallback onUpdate,
    VoidCallback onCancel,
    ) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  showCupertinoDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 280),
            margin: const EdgeInsets.symmetric(horizontal: 20.0),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[800] : Colors.white,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, right: 8.0),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(dialogContext).pop();
                        onCancel();
                      },
                      child: Icon(
                        CupertinoIcons.xmark,
                        size: 20,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                  child: Text(
                    "location_services_disabled".tr(),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2.0),
                  child: Text(
                    "location_enable_for_explore_screen".tr(),
                    // "Please enable location services for the best experience.",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    textAlign: TextAlign.center,

                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 8.0),
                  width: double.infinity,
                  height: 0.8,
                  color: CupertinoColors.systemGrey4.resolveFrom(context),
                ),
                GestureDetector(
                  onTap: () {
                    // Navigator.of(dialogContext).pop();
                    onUpdate();
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: Text(
                      'open_settings'.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

