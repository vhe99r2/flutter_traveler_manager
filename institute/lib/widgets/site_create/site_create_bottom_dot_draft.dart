import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/widgets/site_create/PageViewDotIndicator.dart';

class SiteCreateBottomDotDraft extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final bool isEdit;
  final VoidCallback onBack;
  final VoidCallback onNext;

  const SiteCreateBottomDotDraft({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.isEdit,
    required this.onBack,
    required this.onNext,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          // Back Button with fixed width
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: currentIndex > 0 ? onBack : null,
              child: Text(
                isEdit ? "site_crt_btn_text_pause".tr() : "site_crt_btn_text_draft".tr(),
                style: const TextStyle(color: Colors.blue),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          // Dot Indicator with flexibility
          Expanded(
            child: Center(
              child: PageViewDotIndicator(
                currentItem: currentIndex,
                count: totalCount,
                unselectedColor: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(fontSize: 16).color
                    ?.withAlpha(70) ??
                    Colors.black26,
                selectedColor: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(fontSize: 16).color ??
                    Colors.blue,
                duration: const Duration(milliseconds: 200),
                boxShape: BoxShape.circle,
                onItemClicked: (index) {
                  // Optional: Handle dot click
                },
              ),
            ),
          ),

          // Next Button with fixed width
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: currentIndex <= totalCount - 1 ? onNext : null,
              child: Text(
                isEdit ? "site_crt_btn_text_update".tr() : "site_crt_btn_text_create".tr(),
                style: const TextStyle(color: Colors.blue),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
