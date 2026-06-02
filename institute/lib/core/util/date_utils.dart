import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

class DateUtil {
  static String formatDateToISO(DateTime dateTime) {
    final DateFormat formatter = DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");
    return formatter.format(dateTime);
  }

  // Method to convert the date from "2024-09-17T11:38:32.000000Z" to "17-09-2024 11:38 AM"
  static String formatDate(String dateString) {
    // Parse the input string to DateTime
    DateTime dateTime = DateTime.parse(dateString);

    // Format the DateTime to the desired output format
    String formattedDate = DateFormat('dd-MM-yyyy hh:mm a').format(dateTime);

    return formattedDate;
  }

  // Method to convert the date from "2024-09-17" to "17-09-2024 11:38 AM"
  static String formatDateWithYYYYMMDD(String dateString) {
    // Parse the input string to DateTime
    DateTime dateTime = DateTime.parse(dateString);

    // Format the DateTime to the desired output format
    String formattedDate = DateFormat("dd MMM yyyy").format(dateTime);

    return formattedDate;
  }

  static String getCurrentDate() {
    // Parse the input string to DateTime
    DateTime dateTime = DateTime.now();

    // Format the DateTime to the desired output format 2024-09-20
    String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);

    return formattedDate;
  }

  static Future<DateTime?> showCustomDatePicker(BuildContext context,
      {String title = "Date Created",
      String? startDateStr,
      String? endDateStr,
      String? initialDateStr}) async {
    DateTime? startDate = startDateStr != null
        ? DateFormat('yyyy-MM-dd').parse(startDateStr)
        : DateTime(1500);
    DateTime? endDate = endDateStr != null
        ? DateFormat('yyyy-MM-dd').parse(endDateStr)
        : DateTime(2101);
    DateTime? initialDate = initialDateStr != null
        ? DateFormat('yyyy-MM-dd').parse(initialDateStr)
        : DateTime.now();
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final ThemeData theme = Theme.of(context).copyWith(
      colorScheme: isDarkMode
          ? ColorScheme.dark(
              primary: Colors.grey[850]!,
              onPrimary: Colors.white,
              onSurface: Colors.white70,
            )
          : ColorScheme.light(
              primary:
                  HexColor.fromHex("#235de3"),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: isDarkMode ? Colors.white70 : Colors.grey,
        ),
      ),
      textTheme: TextTheme(
        headlineSmall: TextStyle(
          fontSize: 16.0,
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
    );

    final DateTime? picked = await showDatePicker(
      helpText: title,
      context: context,
      initialDate: initialDate,
      firstDate: startDate,
      lastDate: endDate,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: theme,
          child: child!,
        );
      },
    );

    // if (picked != null) {
    //   return DateFormat('yyyy-MM-dd').format(picked);
    // }
    return picked;
  }
}
