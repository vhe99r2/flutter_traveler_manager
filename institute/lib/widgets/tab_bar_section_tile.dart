import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

class TabBarSectionTile extends StatelessWidget {
  final String text;
  final Function(String) onTap;

  const TabBarSectionTile({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 28),
      minVerticalPadding: 20,
      title: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      trailing: Icon(
        size: 18,
        Icons.arrow_forward_ios,
        color: Theme.of(context).iconTheme.color,
      ),
      onTap: () {
        onTap(text);
      },
      tileColor: Theme.of(context).appBarTheme.backgroundColor == Colors.white
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
    );
  }
}
