import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/constant/colors.dart';

class SignInAlertDialog extends StatelessWidget {
  final Function onConfirm;
  final String title;
  final String subtitle;

  const SignInAlertDialog({
    super.key,
    required this.onConfirm,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        textAlign: TextAlign.center,
      ),
      content: Text(subtitle, textAlign: TextAlign.center),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kCommonButtonBackgroundColor,
          ),
          onPressed: () => {Navigator.of(context).pop(), onConfirm()},
          child: Text('alt_dlg_sign_in'.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kCommonButtonBackgroundColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
          child: Text('cancel'.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}
