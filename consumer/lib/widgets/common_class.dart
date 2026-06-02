import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:tmo/core/extension/color_code_extension.dart';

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
}
