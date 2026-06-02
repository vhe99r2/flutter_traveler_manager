import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomDropdownButton extends StatefulWidget {
  String selectedValue;
  final List<String> items;
  final Function(String) onChanged;

  CustomDropdownButton({
    super.key,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
  });

  @override
  _CustomDropdownButtonState createState() => _CustomDropdownButtonState();
}

class _CustomDropdownButtonState extends State<CustomDropdownButton> {
  @override
  Widget build(BuildContext context) {
    // Retrieve the current theme's color scheme
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: widget.selectedValue.isEmpty ? null : widget.selectedValue,
        icon: const Icon(Icons.arrow_drop_down),
        borderRadius: BorderRadius.circular(8), // Rounded corners
        dropdownColor:
            colorScheme.surface, // Adjust dropdown color based on theme
        onChanged: (String? newValue) {
          setState(() {
            widget.selectedValue = newValue ?? "";
            widget.onChanged(widget.selectedValue);
          });
        },
        items: widget.items.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(value,
                    style: const TextStyle(
                      fontSize: 12,
                    )),
                if (widget.selectedValue == value)
                  const Icon(Icons.check,
                      color: Colors.blue), // Tick mark color based on theme
              ],
            ),
          );
        }).toList(),
        selectedItemBuilder: (BuildContext context) {
          return widget.items.map((String value) {
            return Center(
              child: Text(
                widget.selectedValue.isEmpty
                    ? 'custom_dropdown_txt_select_an_option'.tr()
                    : widget.selectedValue,
                style: const TextStyle(
                  fontSize: 12,
                ),
              ),
            );
          }).toList();
        },
      ),
    );
  }
}
