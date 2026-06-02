import 'package:tmo_institution/core/constant/images.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

class GetLocationButton extends StatelessWidget {
  final Function() onClick;
  final String? titleText;
  final Color? color;
  final double? cornerRadius;
  final EdgeInsets padding;
  final bool showCheckMark;
  const GetLocationButton(
      {super.key,
      required this.onClick,
      this.titleText,
      this.color,
      this.cornerRadius,
      this.padding = const EdgeInsets.symmetric(horizontal: 16),
      this.showCheckMark = false,});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 150,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: HexColor.fromHex("#F0F0F0"),
          borderRadius: BorderRadius.circular(cornerRadius ?? 8.0),
        ),
        child: ElevatedButton(
            onPressed: onClick,
            style: ButtonStyle(
              padding: WidgetStateProperty.all<EdgeInsets>(padding),
              backgroundColor: WidgetStateProperty.all<Color>(HexColor.fromHex("#F0F0F0")),
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(cornerRadius ?? 4.0)),
              ),
            ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Check mark icon (only shown if showCheckMark is true)
                Flexible(
                  child: Text(
                    titleText!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: HexColor.fromHex("#007AFF"),
                        fontSize: 15
                    ),
                  ),
                ),
                if (showCheckMark) ...[
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 18,
                  ),
                  const SizedBox(width: 0),
                ],
              ],
            ),
          ),
        ),
    );
  }
}