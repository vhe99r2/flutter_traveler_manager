import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TabBarSectionHeader extends StatelessWidget {
  final String title;

  const TabBarSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 18),
      ),
    );
  }
}
