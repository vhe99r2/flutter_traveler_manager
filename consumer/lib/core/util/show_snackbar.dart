import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constant/other/top_snackbar_flutter.dart';

// void showSnackBar(BuildContext context, String message) {
//   final snackBar = SnackBar(
//     dismissDirection: DismissDirection.up,
//     content: Text(message),
//     behavior: SnackBarBehavior.floating,
//     margin: EdgeInsets.only(
//         bottom: MediaQuery.of(context).size.height - 200, left: 10, right: 10),
//   );

//   // Find the ScaffoldMessenger in the widget tree
//   // and use it to show a SnackBar.
//   ScaffoldMessenger.of(context).showSnackBar(snackBar);
// }
// void showSnackBar(BuildContext context, String message) {
//   final bool isLightMode = Theme.of(context).brightness == Brightness.light;
//
//   OverlayEntry overlayEntry = OverlayEntry(
//     builder: (context) => Positioned(
//       top: 60, // Position from the top
//       left: 10,
//       right: 10,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//         decoration: BoxDecoration(
//           color: Theme.of(context).dialogBackgroundColor,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Text(
//           message,
//           style: Theme.of(context).textTheme.labelSmall?.copyWith(
//               fontSize: 16,
//               color: isLightMode
//                   ? Colors.white
//                   : Colors.black), //!.copyWith(fontSize: 20),
//         ),
//       ),
//     ),
//   );
//
//   // Insert the overlay
//   Overlay.of(context).insert(overlayEntry);
//
//   // Remove the overlay after a delay (e.g., 2 seconds)
//   Future.delayed(Duration(seconds: 3), () {
//     overlayEntry.remove();
//   });
// }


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

// void showSnackBar(BuildContext context, String message) {
//   final bool isLightMode = Theme.of(context).brightness == Brightness.light;
//   OverlayEntry? overlayEntry;
//
//   overlayEntry = OverlayEntry(
//     builder: (context) => Positioned(
//       top: 60,
//       left: 10,
//       right: 10,
//       child: Material(
//         color: Colors.transparent,
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           decoration: BoxDecoration(
//             color: Theme.of(context).dialogBackgroundColor,
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Text(
//             message,
//             style: Theme.of(context).textTheme.labelSmall?.copyWith(
//               fontSize: 16,
//               color: isLightMode ? Colors.white : Colors.black,
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
//
//   Overlay.of(context).insert(overlayEntry);
//
//   Future.delayed(Duration(seconds: 3), () {
//     overlayEntry?.remove();
//   });
// }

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
            fontSize: 16, color: isLightMode ? Colors.white : Colors.black),
        icon: null,
        backgroundColor: isLightMode ? Colors.black : Colors.white),
  );
}
