import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/extension/color_code_extension.dart';

class UnderlinedTextWithSuffix extends StatelessWidget {
  final String text;
  final Widget? suffix;
  final VoidCallback onTap;
  final bool topDivider;
  final TextStyle? textStyle;

  const UnderlinedTextWithSuffix({
    super.key,
    required this.text,
    required this.suffix,
    required this.onTap,
    this.topDivider = false,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(color: HexColor.fromHex("#B5B8BC")),
              top: topDivider
                  ? BorderSide(color: HexColor.fromHex("#B5B8BC"))
                  : BorderSide.none),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                text,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(fontSize: 16),
              ),
            ),
            if (suffix != null) ...[
              const SizedBox(width: 8),
              suffix!,
            ],
          ],
        ),
      ),
    );
  }
}
