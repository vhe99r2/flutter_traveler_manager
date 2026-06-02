import 'package:flutter/material.dart';

class TabBarSectionHeader extends StatelessWidget {
  final String title;

  TabBarSectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 22),
      ),
    );
  }
}
