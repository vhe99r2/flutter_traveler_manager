import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DataUnavialbleWidget extends StatelessWidget {

  const DataUnavialbleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Text(
          'data_unavailable_txt'.tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.bold
          ),
          textAlign: TextAlign.center, // Ensures the text is centered
        ),
      ),
    );
  }
}
