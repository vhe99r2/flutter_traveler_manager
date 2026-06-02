import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppAlertDialog extends StatelessWidget {
  final Function onConfirm;
  final String title;
  final String subtitle;

  const AppAlertDialog({
    super.key,
    required this.onConfirm,
    required this.title,
    required this.subtitle,
  });


  static Future<void> showCustom({
    required BuildContext context,
    String? title,
    String? content,
    required List<Widget> actions,
  }) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: title != null ? Text(title) : null,
        content: content != null ? Text(content) : null,
        actions: actions,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(subtitle),
      actions: [
        ElevatedButton(
          onPressed: () => onConfirm(),
          child: Text('dialog_btn_confirm'.tr()),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('dialog_btn_cancel'.tr()),
        ),
      ],
    );
  }
}
