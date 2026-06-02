import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../localization/presentation/bloc/locale_bloc.dart';

class LanguageSelectionBottomSheet extends StatelessWidget {
  final Function(Locale) onClick;

  const LanguageSelectionBottomSheet({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final iconColor = Theme.of(context).iconTheme.color;

    return SafeArea(
        child: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                color: colorScheme.background,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'select_language'.tr(),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildLanguageTile(context, 'English', const Locale('en'), iconColor),
                    _buildLanguageTile(context, 'Hindi', const Locale('hi'), iconColor),
                    _buildLanguageTile(context, 'Spanish', const Locale('es'), iconColor),
                    _buildLanguageTile(context, 'French', const Locale('fr'), iconColor),
                    _buildLanguageTile(context, 'French (Canada)', const Locale('fr', 'CA'), iconColor),
                    _buildLanguageTile(context, 'Portuguese', const Locale('pt'), iconColor),
                    _buildLanguageTile(context, 'Italian', const Locale('it'), iconColor),
                    _buildLanguageTile(context, 'German', const Locale('de'), iconColor),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            )));
  }

  Widget _buildLanguageTile(
      BuildContext context, String title, Locale locale, Color? iconColor) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return InkWell(
      onTap: () {
        onClick(locale);
        context.pop();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
            // Icon(Icons.arrow_forward_ios, size: 16, color: iconColor),
          ],
        ),
      ),
    );
  }
}

