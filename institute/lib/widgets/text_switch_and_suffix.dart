import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/extension/color_code_extension.dart';

class TextSwitchAndSuffix extends StatelessWidget {
  final String text;
  final Widget? suffix;
  final VoidCallback onTap;
  final bool topDivider;
  final TextStyle? textStyle;
  final double height;

  const TextSwitchAndSuffix({
    super.key,
    required this.text,
    required this.suffix,
    required this.onTap,
    this.topDivider = false,
    this.textStyle,
    this.height = 60,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: double.maxFinite,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
        decoration: BoxDecoration(
            color: Theme.of(context).appBarTheme.backgroundColor == Colors.white
                ? HexColor.fromHex("#F0F0F0")
                : HexColor.fromHex("#202020")),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodySmall,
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
