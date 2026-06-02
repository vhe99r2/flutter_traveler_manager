import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/widgets/site_create/PageViewDotIndicator.dart';

class SiteBottomDot extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final String nextTitle;

  const SiteBottomDot({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.onBack,
    required this.onNext,
    this.nextTitle = "",
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        children: [
          /// Back Button
          IntrinsicWidth(
            child: TextButton(
              onPressed: currentIndex > 0 ? onBack : null,
              child: Text(
                (currentIndex == 0) ? "" : "btn_text_back".tr(),
                style: const TextStyle(color: Colors.blue),
              ),
            ),
          ),

          /// Dot Indicator
          Expanded(
            child: Center(
              child: PageViewDotIndicator(
                currentItem: currentIndex,
                count: totalCount,
                unselectedColor: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(fontSize: 16)
                    .color
                    ?.withAlpha(70) ??
                    Colors.black26,
                selectedColor: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(fontSize: 16)
                    .color ??
                    Colors.blue,
                duration: const Duration(milliseconds: 200),
                boxShape: BoxShape.circle,
                onItemClicked: (index) {
                  // Optional
                },
              ),
            ),
          ),

          /// Next Button
          IntrinsicWidth(
            child: TextButton(
              onPressed: currentIndex <= totalCount - 1 ? onNext : null,
              child: Text(
                (nextTitle.isNotEmpty)
                    ? nextTitle
                    : (currentIndex == totalCount - 1)
                    ? "site_crt_btn_text_publish".tr()
                    : "site_crt_btn_text_next".tr(),
                style: const TextStyle(color: Colors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
