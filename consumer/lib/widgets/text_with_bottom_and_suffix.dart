import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tmo/core/extension/color_code_extension.dart';

class UnderlinedTextWithSuffix extends StatelessWidget {
  final String text;
  final Widget? suffix;
  final VoidCallback onTap;
  final bool topDivider;
  final TextStyle? textStyle;

  const UnderlinedTextWithSuffix({
    Key? key,
    required this.text,
    required this.suffix,
    required this.onTap,
    this.topDivider=false,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(vertical: 16,horizontal: 8),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: HexColor.fromHex("#B5B8BC")),top: topDivider?BorderSide(color: HexColor.fromHex("#B5B8BC")):BorderSide.none),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16),
              ),
            ),
            if (suffix != null) ...[
              SizedBox(width: 8),
              suffix!,
            ],
          ],
        ),
      ),
    );
  }
}