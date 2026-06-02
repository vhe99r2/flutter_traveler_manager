import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

import '../features/organization_data/presentation/widgets/export_data_enum.dart';

class TabBarRadioTile extends StatelessWidget {
  final String text;
  final ExportDataEnum groupValue;
  final ExportDataEnum value;
  final Function(ExportDataEnum) onTap; // Callback for onTap event

  const TabBarRadioTile(
      {super.key,
      required this.text,
      required this.value,
      required this.groupValue,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).appBarTheme.backgroundColor == Colors.white
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
      child: ListTile(
        minVerticalPadding: 20,
        title: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        leading: Radio(
            value: value,
            groupValue: groupValue,
            onChanged: (ExportDataEnum? value) {
              onTap(value!);
            }),
        onTap: () {
          //  onTap(text); // Call the provided onTap function
        },
        tileColor: Theme.of(context).appBarTheme.backgroundColor == Colors.white
            ? HexColor.fromHex("#F0F0F0")
            : HexColor.fromHex("#202020"),
      ),
    );
  }
}
